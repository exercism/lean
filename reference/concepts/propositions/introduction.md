# Introduction

Lean is a programming language, but it is also a proof assistant: it can check that a statement about your code is true.
Such a statement, once proved, works like a test that Lean runs at every build: it cannot be skipped, and if a change to the code makes it false, the build fails.
This concept introduces the basic ideas.

## Propositions

A `Bool` is a value that a program computes: `true` or `false`.
A proposition is a statement, which may be true or false, and whose type is `Prop`.
`#check` shows an expression and its type, without evaluating it.

```lean
#check 2 + 2 == 4 -- 2 + 2 == 4 : Bool
#check 2 + 2 = 4  -- 2 + 2 = 4 : Prop
```

`==` computes a `Bool`, while `=` states that two values are equal.
Propositions are built with these symbols:

| symbol | meaning          | example                |
| ------ | ---------------- | ---------------------- |
| `=`    | equals           | `2 + 2 = 4`            |
| `≠`    | is not equal to  | `2 + 2 ≠ 5`            |
| `∧`    | and              | `1 < 2 ∧ 2 < 3`        |
| `∨`    | or               | `1 = 2 ∨ 2 = 2`        |
| `¬`    | not              | `¬ (1 = 2)`            |
| `→`    | implies          | `x = 1 → x + 1 = 2`    |
| `∀`    | for all          | `∀ n : Nat, n + 0 = n` |
| `∈`    | is an element of | `4 ∈ [2, 4, 6]`        |

In an editor with Lean support, you can type them as `\ne`, `\and`, `\or`, `\not`, `\to`, `\forall` and `\in`.

## Theorems and proofs

A proof of a proposition is a value whose type is that proposition.
`theorem` names a proof, much like `def` names a value.
`example` checks a proof without naming it.

```lean
theorem two_plus_two : 2 + 2 = 4 := rfl

example : 10 * 10 = 100 := rfl
```

`rfl` proves that two sides are equal when Lean can compute both and get the same result.
If the proof does not prove the statement, Lean reports an error, and the program does not compile.

## Proofs by `decide`

`by decide` proves a proposition that Lean can check by computation, such as a comparison of numbers or a statement about every element of a given list.

```lean
example : 3 < 5 := by decide
example : ¬ (7 = 8) := by decide
example : ∀ x ∈ [2, 4, 6], x % 2 = 0 := by decide
```

## Proving `∧` and `∨`

A proof of `p ∧ q` is a pair of proofs, written `⟨proof of p, proof of q⟩`.
A proof of `p ∨ q` is a proof of either side, wrapped in `Or.inl` for the left side or `Or.inr` for the right side.

```lean
example : 2 + 2 = 4 ∧ 3 * 3 = 9 := ⟨rfl, rfl⟩
example : 1 = 2 ∨ 2 = 2 := Or.inr rfl
```

## Proofs about your functions

Proofs can mention your own functions.

```lean
def triple (n : Nat) : Nat := 3 * n

theorem triple_two : triple 2 = 6 := rfl
```

## From propositions to `Bool`

`decide` also works as a function: it turns a proposition that Lean can check into a `Bool`.

```lean
#eval decide (2 + 2 = 4)              -- true
#eval decide (∀ x ∈ [1, 3, 5], x < 4) -- false
```

This is why `if x < 5 then …` works, although `x < 5` is a proposition: Lean decides it.
