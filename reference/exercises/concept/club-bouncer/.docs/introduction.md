# Introduction

Often, only some values of a type make sense.
A percentage is a `Nat` up to `100`, and a day of the month is a `Nat` from `1` to `31`.
A subtype is a type of the values that satisfy a condition.

## Subtypes

`{ x : Nat // x ≤ 100 }` is the type of natural numbers that are at most `100`.
A value of this type is a pair: a number, and a proof that the number satisfies the condition.

```lean
abbrev Percent := { x : Nat // x ≤ 100 }

def half : Percent := ⟨50, by decide⟩
```

`⟨50, by decide⟩` builds the value from the number and the proof.
Lean does not accept `⟨150, by decide⟩`: `by decide` fails, because `150 ≤ 100` is false.

`abbrev` gives the subtype a name, and lets Lean see through the name to find instances such as `Repr` and `BEq`.

## Using a subtype

`.val` returns the value, and `.property` the proof.

```lean
#eval half.val      -- 50
#check half.property -- half.property : ↑half ≤ 100
#eval half.val + 1  -- 51
```

The arrow `↑` in `↑half` is short for `half.val`.

## Smart constructors

Values that come from users or files must be checked at run time.
A smart constructor checks the condition, and returns `none` when it does not hold.
`if h : …` names the proof, so that it can be put inside the value.

```lean
def mkPercent (x : Nat) : Option Percent :=
  if h : x ≤ 100 then some ⟨x, h⟩ else none

#eval mkPercent 30  -- some 30
#eval mkPercent 130 -- none
```

Once a value has been checked, the rest of the program can rely on it, and never needs to check it again.
