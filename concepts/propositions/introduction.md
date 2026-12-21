# Introduction

A test checks a function on the handful of inputs that somebody thought of.
Lean can do more, because it is also a **proof assistant**: a program that checks that a statement is true, in every case, before the program runs.
A proved statement works like a test that cannot be skipped: if a later change to the code makes it false, the build fails.

No mainstream language has this, so most of this concept will be new.
All of it rests on two ideas: a statement is a type, and a proof is a value of that type.

## Propositions

A **proposition** is a statement that may be true or false, such as "2 + 2 equals 4" or "every number in this list is even".
The type of a proposition is `Prop`.

A proposition is not a `Bool`.
A `Bool` is a value that the program computes when it runs: `true` or `false`.
A proposition is a claim, and writing it down computes nothing.
`#check` shows an expression and its type, without evaluating it.

```lean
#check 2 + 2 == 4 -- 2 + 2 == 4 : Bool
#check 2 + 2 = 4  -- 2 + 2 = 4 : Prop
#check 2 + 2 = 5  -- 2 + 2 = 5 : Prop
```

`==` asks a question and computes the answer, while `=` states that the two sides are the same.
The last line is a perfectly good proposition.
It happens to be false, so nobody will ever prove it, but stating it is not an error.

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

Here is the central idea: **a proof of a proposition is a value whose type is that proposition**.
Just as `5` is a value of type `Nat`, a proof of `2 + 2 = 4` is a value of type `2 + 2 = 4`.
So checking a proof is something that Lean already does all the time: it checks that a value has the type it is declared with.

`theorem` names a proof, much like `def` names a value.
`example` checks a proof without naming it.

```lean
theorem two_plus_two : 2 + 2 = 4 := rfl

example : 10 * 10 = 100 := rfl
```

| declaration                               | name           | type        | value          |
| ----------------------------------------- | -------------- | ----------- | -------------- |
| `def five : Nat := 5`                     | `five`         | `Nat`       | `5`            |
| `theorem two_plus_two : 2 + 2 = 4 := rfl` | `two_plus_two` | `2 + 2 = 4` | `rfl`, a proof |

`rfl` is the simplest proof: it proves that two sides are equal when Lean can compute both and get the same result.
It works with your own functions too, because Lean computes them.

```lean
def triple (n : Nat) : Nat := 3 * n

theorem triple_two : triple 2 = 6 := rfl
```

A proof that does not prove its statement is a type error, like any other value of the wrong type, and the file does not compile.

```lean
example : 2 + 2 = 5 := rfl -- error: Type mismatch
```

~~~~exercism/note
A theorem prints nothing and returns nothing that you can look at.
Its whole effect is that the file compiles.
When a file with theorems builds without errors, every one of them has been checked.
~~~~

## Proofs by `decide`

`by decide` proves a proposition that Lean can check by computation, such as a comparison of numbers, or a statement about every element of a given list.

```lean
example : 3 < 5 := by decide
example : ¬ (7 = 8) := by decide
example : ∀ x ∈ [2, 4, 6], x % 2 = 0 := by decide
```

In the last line, Lean tries the three elements one by one.
This only works because the list is given: there is no way to try every `Nat`.

## Proving `∧` and `∨`

To prove "`p` and `q`", you need both proofs.
A proof of `p ∧ q` is a pair of proofs, written `⟨proof of p, proof of q⟩`.

To prove "`p` or `q`", one proof is enough, but you have to say which side it proves.
`Or.inl` wraps a proof of the left side, and `Or.inr` a proof of the right side.

```lean
example : 2 + 2 = 4 ∧ 3 * 3 = 9 := ⟨rfl, rfl⟩
example : 1 = 2 ∨ 2 = 2 := Or.inr rfl
```

In the second line, `rfl` proves `2 = 2`, the right side, so it goes inside `Or.inr`.
The left side is false, and it does not matter.

## Known facts

Not everything can be computed.
Whether it rained on Monday is a fact about the world, and no function returns it.
`axiom` states a fact without a proof, and Lean accepts it as it is.

```lean
inductive Day where
  | monday
  | tuesday

axiom Rained : Day → Prop
axiom Flooded : Day → Prop
axiom Closed : Day → Prop

axiom gauge : Rained .monday
axiom lowStreet : ∀ d, Rained d → Flooded d
axiom market : ∀ d, Flooded d → Closed d
```

`Rained` takes a day and gives a proposition: `Rained .monday` is the claim that it rained on Monday.
`Rained`, `Flooded` and `Closed` have no definition, so `rfl` and `by decide` cannot prove anything about them.
All that is known about them is what the last three axioms say:

- `gauge`: it rained on Monday.
- `lowStreet`: on any day when it rained, the low street was flooded.
- `market`: on any day when the low street was flooded, the market was closed.

## Using a fact

Was the low street flooded on Monday?
Common sense says yes: `lowStreet` covers every day, so it covers Monday, and `gauge` says that it rained.
In Lean, this reasoning is written as a function call, because two kinds of proofs work like functions:

- A proof of `∀ d, …` takes a value, and returns the proof for that value.
- A proof of `p → q` takes a proof of `p`, and returns a proof of `q`.

```lean
theorem monday_flood : Flooded .monday := lowStreet .monday gauge
```

| expression                | what it proves                     |
| ------------------------- | ---------------------------------- |
| `lowStreet`               | `∀ d, Rained d → Flooded d`        |
| `lowStreet .monday`       | `Rained .monday → Flooded .monday` |
| `gauge`                   | `Rained .monday`                   |
| `lowStreet .monday gauge` | `Flooded .monday`                  |

Longer chains of reasoning nest the calls.
A theorem, once proved, is a known fact as well, and can be used in the same way.

```lean
theorem monday_closed : Closed .monday := market .monday (lowStreet .monday gauge)

example : Closed .monday := market .monday monday_flood
```

## From propositions to `Bool`

`decide` also works as a function: it turns a proposition that Lean can check by computation into a `Bool`.

```lean
#eval decide (2 + 2 = 4)              -- true
#eval decide (∀ x ∈ [1, 3, 5], x < 4) -- false
```

This is why `if x < 5 then … else …` has worked all along, although `x < 5` is a proposition: Lean decides it.

Programs compare with `==`, and statements about programs are written with `=`.
