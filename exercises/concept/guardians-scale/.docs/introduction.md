# Introduction

Often, only some values of a type make sense.
A percentage is a `Nat` up to `100`, and a day of the month is a `Nat` from `1` to `31`.
In most languages, every function that receives such a number either checks it again or hopes that somebody else did.

A **subtype** is a type of the values that satisfy a condition.
A function that takes a subtype cannot receive a bad value, so it has nothing to check.

## Subtypes

`{ x : Nat // x ≤ 100 }` is the type of the natural numbers that are at most `100`.
Read `//` as "such that".
A value of this type is a pair: a number, and a proof that the number satisfies the condition.

```lean
abbrev Percent := { x : Nat // x ≤ 100 }

def half : Percent := ⟨50, by decide⟩
```

`⟨50, by decide⟩` builds the value from the number and the proof.
Lean does not accept `⟨150, by decide⟩`: `by decide` fails, because `150 ≤ 100` is false.

`abbrev` gives the subtype a name, and lets Lean see through the name to find instances such as `Repr` and `BEq`.

## Using a subtype

`.val` returns the number, and `.property` the proof.

```lean
#eval half.val       -- 50
#check half.property -- half.property : half.val ≤ 100
#eval half.val + 1   -- 51
```

`half.val + 1` is a plain `Nat` again.
The proof was about `50`, and says nothing about `51`, so the result of a computation has to be checked anew before it can be a `Percent`.

## Smart constructors

`by decide` works for a number that is written in the program.
A value that comes from a user, a file or a computation is only known when the program runs, so it must be checked then.
A **smart constructor** is a function that does this check, and returns `none` when the condition does not hold.
`if h : …` names the proof, so that it can be put inside the value.

```lean
def mkPercent (x : Nat) : Option Percent :=
  if h : x ≤ 100 then some ⟨x, h⟩ else none

#eval mkPercent 30  -- some 30
#eval mkPercent 130 -- none
```

This is the only place where the check is written.
Once a value has passed it, the rest of the program relies on its type, and never checks again.

## Using the proof

The proof inside a subtype is not just a label: Lean uses it.
When an index into a `Vector` or an `Array` needs a proof that it is in range, Lean searches the facts in scope, and the property of a subtype is one of them.

```lean
def grades : Vector String 101 :=
  Vector.ofFn fun i => if i.val < 50 then "fail" else "pass"

def grade (p : Percent) : String := grades[p.val]

#eval grade half -- "pass"
```

`Vector.ofFn` builds a vector by computing each element from its index, which it receives as a `Fin 101` here.
So `grades` has `101` elements, one for each percentage from `0` to `100`.
`p.val` is at most `100`, so `grades[p.val]` needs no `?` and no `!`.
