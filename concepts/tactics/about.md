# About

`rfl` and `decide` prove facts about particular values, by computing them.
A statement about all numbers, such as `∀ n : Nat, 0 + n = n`, cannot be checked by computing every case.
For these, the proof is written step by step, with **tactics**.

This is where proofs pay off in a program.
A test checks a function on the few inputs you thought of, while a theorem about it covers every input.

## Goals and tactic proofs

`by` starts a tactic proof.
A tactic proof works backward.
It starts from the **goal**, the statement that is left to prove, and each tactic replaces the goal by a simpler one, until nothing is left.

At every step, Lean keeps a **proof state**: the things that are known so far, and the goal.
It is displayed with the known things on top, and the goal after the symbol `⊢`.

```text
n : Nat
h : n > 0
⊢ n + n > 1
```

Read this as: "`n` is a `Nat`, `h` is a proof that `n > 0`, and it remains to prove that `n + n > 1`."

Writing a tactic proof is a conversation with this display: look at the goal, pick a tactic, look again.
VS Code with the Lean extension and the [Lean web editor][live] show the state next to the proof as you type.
Exercism's online editor does not show it.

~~~~exercism/note
A proof that stops too early gives the error `unsolved goals`, followed by the state at that point.
When you cannot see the state in your editor, this message tells you what is left to prove.
~~~~

[live]: https://live.lean-lang.org/

## `intro` and `exact`

To prove `p → q`, you assume `p` and prove `q`.
`intro h` does that: it moves `p` from the goal into the known things, under the name `h`.
`exact e` closes the goal, when `e` is a proof of exactly the goal.

```lean
theorem same (p : Prop) : p → p := by
  intro h
  exact h
```

| after     | known   | goal    |
| --------- | ------- | ------- |
| `by`      |         | `p → p` |
| `intro h` | `h : p` | `p`     |
| `exact h` |         | done    |

The parameters of a theorem, such as `(p : Prop)`, are known from the start.
A theorem with a parameter holds for every value of it.

`exact` also takes a known fact applied to its arguments, written as in the `propositions` concept.

```lean
axiom Wet : Nat → Prop
axiom rain : ∀ n, Wet n → Wet (n + 1)

theorem next_wet (n : Nat) : Wet n → Wet (n + 1) := by
  intro h
  exact rain n h
```

After `intro h`, the goal is `Wet (n + 1)`, and `rain n h` is a proof of exactly that.

## `omega`, `unfold` and `simp`

Some tactics do the routine work for you.

`omega` proves goals about whole numbers: `+`, `-`, multiplication by a constant, `<`, `≤` and `=` on `Nat` and `Int`.
It uses the known facts on its own.

```lean
theorem tighter (n : Nat) : n < 3 → n + 2 < 5 := by
  intro h
  omega
```

`omega` knows nothing about your own functions.
`unfold f` replaces `f` in the goal by its definition, so that `omega` can see the arithmetic inside.

```lean
def double (n : Nat) : Nat := n + n

theorem positive_double (n : Nat) : n > 0 → double n > 1 := by
  intro h
  unfold double
  omega
```

| after           | known       | goal                   |
| --------------- | ----------- | ---------------------- |
| `by`            |             | `n > 0 → double n > 1` |
| `intro h`       | `h : n > 0` | `double n > 1`         |
| `unfold double` | `h : n > 0` | `n + n > 1`            |
| `omega`         |             | done                   |

`unfold f at h` unfolds `f` in the known fact `h` instead of the goal.

```lean
theorem halve (n : Nat) : double n = 10 → n = 5 := by
  intro h
  unfold double at h
  omega
```

`simp` simplifies the goal with a large collection of known facts about numbers, lists, strings and logic, and closes it if it becomes obviously true.
`simp [f]` also uses the definition of `f`.

```lean
theorem zero_add_again (n : Nat) : 0 + n = n := by
  simp
```

## `constructor`

`constructor` splits a goal `p ∧ q` into two goals, `p` and `q`.
Each goal is then proved in its own block, marked with `·`, which is typed as `\.`.

```lean
theorem both (n : Nat) : n < 3 → n < 5 ∧ n ≠ 4 := by
  intro h
  constructor
  · omega
  · omega
```

For a goal `p ∨ q`, choose a side as before: `exact Or.inl …` or `exact Or.inr …`.

## `cases`

When a value can only be one of a few things, a statement about it can be proved one case at a time.
`cases x` splits the proof into one goal per constructor of `x`'s type, in the order of the constructors.
In each goal, `x` is replaced by that constructor.

```lean
theorem false_or_true (b : Bool) : b = false ∨ b = true := by
  cases b
  · exact Or.inl rfl
  · exact Or.inr rfl
```

`Bool` has the constructors `false` and `true`, so the first block proves `false = false ∨ false = true`, and the second proves `true = false ∨ true = true`.

When the same tactic proves every case, `<;>` runs it on all of them.

```lean
theorem not_not (b : Bool) : (!(!b)) = b := by
  cases b <;> rfl
```

## `induction`

`cases` cannot cover every natural number, because there is no end to them.
**Induction** can, with the idea behind climbing a ladder: if you can reach the first rung, and from any rung you can reach the next one, then you can reach every rung.

To prove a statement for every `n`:

1. Prove it for `0`.
2. Prove it for `k + 1`, with the right to use it for `k`.

The statement for `k` is called the **induction hypothesis**.
It is the same trust that a recursive function puts in its recursive call.

```lean
def zeros : Nat → List Nat
  | 0 => []
  | n + 1 => 0 :: zeros n

theorem length_zeros (n : Nat) : (zeros n).length = n := by
  induction n with
  | zero => rfl
  | succ k ih => simp [zeros, ih]
```

| case        | known                       | goal                             |
| ----------- | --------------------------- | -------------------------------- |
| `zero`      |                             | `(zeros 0).length = 0`           |
| `succ k ih` | `ih : (zeros k).length = k` | `(zeros (k + 1)).length = k + 1` |

In the `zero` case, both sides compute to `0`, so `rfl` is enough.
In the `succ` case, `simp` unfolds `zeros (k + 1)` into `0 :: zeros k`, whose length is `(zeros k).length + 1`, and `ih` turns that into `k + 1`.

The names `k` and `ih` are yours to choose.
`ih` is a proof like any other, so it can also be passed to a known fact with `exact`.

## Which tactic to try

| the goal                                | tactic                             |
| --------------------------------------- | ---------------------------------- |
| `p → q`                                 | `intro h`                          |
| is exactly what a known fact proves     | `exact`                            |
| `p ∧ q`                                 | `constructor`                      |
| `p ∨ q`                                 | `exact Or.inl …`, `exact Or.inr …` |
| arithmetic on `Nat` or `Int`            | `omega`                            |
| mentions a function of yours            | `unfold f`, `simp [f]`             |
| depends on which constructor a value is | `cases x`                          |
| is about every `Nat`                    | `induction n with`                 |

## More tactics

`apply e` uses a fact whose conclusion matches the goal, and leaves what the fact needs as the new goal.
Where `exact` wants every argument at once, `apply` lets you supply them step by step, still working backward.

```lean
theorem wet_after_two (n : Nat) : Wet n → Wet (n + 2) := by
  intro h
  apply rain
  apply rain
  exact h
```

| after        | goal          |
| ------------ | ------------- |
| `intro h`    | `Wet (n + 2)` |
| `apply rain` | `Wet (n + 1)` |
| `apply rain` | `Wet n`       |
| `exact h`    | done          |

`rw [h]` rewrites the goal with an equation `h : a = b`: every `a` becomes `b`.

```lean
theorem same_successor (a b : Nat) (h : a = b) : a + 1 = b + 1 := by
  rw [h]
```

`have` proves a fact in the middle of a proof and gives it a name, for the later steps to use.

```lean
theorem small_double (n : Nat) : n < 3 → double n < 6 := by
  intro h
  have h2 : double n = n + n := rfl
  omega
```

`left` and `right` choose a side of a goal `p ∨ q`, and leave that side as the goal.

```lean
theorem zero_or_more (n : Nat) : n = 0 ∨ n > 0 := by
  cases n
  · left
    rfl
  · right
    omega
```

`rfl` and `decide` are tactics too: after `by`, they do what they do as terms.

## Taking known facts apart

`intro`, `constructor` and `exact Or.inl` build a proof of the goal.
The opposite job is to take apart a fact that is already known.

`obtain ⟨hp, hq⟩ := h` splits a known `h : p ∧ q` into its two halves.
`cases h with` splits a known `h : p ∨ q` into two cases, one for each side.

```lean
theorem and_swap (p q : Prop) : p ∧ q → q ∧ p := by
  intro h
  obtain ⟨hp, hq⟩ := h
  exact ⟨hq, hp⟩

theorem or_swap (p q : Prop) : p ∨ q → q ∨ p := by
  intro h
  cases h with
  | inl hp => exact Or.inr hp
  | inr hq => exact Or.inl hq
```

`simp at h` and `simp [f] at h` simplify a known fact, as `unfold f at h` unfolds one.

## Induction on lists

A list is either empty or an element in front of a shorter list, so induction on lists has the cases `nil` and `cons`.
The induction hypothesis speaks about the rest of the list.

```lean
def total : List Nat → Nat
  | [] => 0
  | x :: rest => x + total rest

theorem total_append (xs ys : List Nat) : total (xs ++ ys) = total xs + total ys := by
  induction xs with
  | nil => simp [total]
  | cons x rest ih =>
    simp [total, ih]
    omega
```

In the `cons` case, `simp` reduces the goal to `x + (total rest + total ys) = x + total rest + total ys`, which is arithmetic, and `omega` finishes it.

Every inductive type has induction in this way, with one case per constructor.

## The limits of `omega` and `simp`

`omega` does not multiply two variables: `a * b = b * a` is beyond it, although `2 * a = a + a` is not.
For such goals, use the facts of the standard library, such as `Nat.mul_comm`, with `exact` or `rw`.

`simp` is not a guarantee either.
When it cannot close a goal, it leaves the simplified goal for the next tactic, and when it cannot simplify anything, it fails.

## A tactic proof is still a value

Tactics do not change what a proof is.
`by` runs the tactics when the file is compiled, and they build an ordinary proof term, a value whose type is the proposition.
`intro` writes a `fun`, `exact` fills in a term, and `constructor` writes `⟨_, _⟩`.
So the two styles mix freely: a term can contain `by …`, and `exact` takes any term.
