# Introduction

`rfl` and `decide` prove facts about particular values, by computing them.
A statement about all numbers, such as `∀ n : Nat, 0 + n = n`, cannot be checked by computing every case.
For these, you write the proof step by step, with tactics.

This is where proofs pay off in a program.
A test checks your function on the few inputs you thought of; a theorem about it covers every input, and Lean checks it again at every build, so it cannot be skipped or go stale.

## Tactic proofs

`by` starts a tactic proof.
Each tactic changes the goal, the statement that is left to prove, until nothing is left.
In VS Code with the Lean extension, and in the Lean web editor, the goal is shown next to the proof: reading it after each step is the best way to write tactic proofs.
Exercism's online editor does not show it.

```lean
theorem zero_add_again (n : Nat) : 0 + n = n := by
  simp
```

Here, the theorem takes a parameter: it holds for every `n`.

## `simp` and `omega`

`simp` simplifies the goal with many known facts, and closes it if it becomes obviously true.
`simp [f]` also unfolds the definition of `f`.
`unfold f` only unfolds the definition.

`omega` proves goals about `+`, `-`, `*` by constants, `<`, `≤` and `=` on `Nat` and `Int`.

```lean
def double (n : Nat) : Nat := n + n

theorem double_ge (n : Nat) : n ≤ double n := by
  unfold double
  omega
```

## `intro` and `exact`

To prove `p → q`, `intro h` assumes `p`, names that assumption `h`, and leaves `q` as the goal.
`exact h` closes the goal with `h`, when `h` proves exactly the goal.

```lean
theorem same (p : Prop) : p → p := by
  intro h
  exact h

theorem positive_double (n : Nat) : n > 0 → double n > 1 := by
  intro h
  unfold double
  omega
```

`omega` uses assumptions such as `h` on its own.

`exact` also takes a known fact that is applied to its arguments, written as in the `propositions` concept.

```lean
axiom Wet : Nat → Prop
axiom rain : ∀ n, Wet n → Wet (n + 1)

theorem next_wet (n : Nat) : Wet n → Wet (n + 1) := by
  intro h
  exact rain n h
```

## `constructor`

`constructor` splits a goal `p ∧ q` into two goals, `p` and `q`.
Each goal is then proved in its own block, marked with `·`.

```lean
theorem both (n : Nat) : n < 3 → n < 5 ∧ n ≠ 4 := by
  intro h
  constructor
  · omega
  · omega
```

## `cases`

`cases x` splits the proof into one case per constructor of `x`'s type.
`<;>` runs the next tactic on every case.

```lean
theorem not_not (b : Bool) : (!(!b)) = b := by
  cases b <;> rfl
```

Without `<;>`, each case gets its own block, in the order of the constructors.

```lean
theorem false_or_true (b : Bool) : b = false ∨ b = true := by
  cases b
  · exact Or.inl rfl
  · exact Or.inr rfl
```

## `induction`

To prove something for every natural number, prove it for `0`, and prove that if it holds for `k`, it holds for `k + 1`.
`induction` sets up these two cases, and calls the fact for `k` the induction hypothesis, here `ih`.

```lean
def zeros : Nat → List Nat
  | 0 => []
  | n + 1 => 0 :: zeros n

theorem length_zeros (n : Nat) : (zeros n).length = n := by
  induction n with
  | zero => rfl
  | succ k ih => simp [zeros, ih]
```

Induction on lists works the same way, with the cases `nil` and `cons`.
