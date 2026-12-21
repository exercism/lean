# About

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

## What a subtype is

`{ x : α // p x }` is notation for `Subtype (fun x => p x)`, a structure with two fields, `val` and `property`.
The anonymous constructor `⟨x, h⟩` is that structure's constructor.

`Fin n` is built in the same way: a `Nat` with a proof that it is below `n`.
So `Fin 101` and `{ x : Nat // x ≤ 100 }` hold the same numbers.
The difference is in what they come with: `Fin` has arithmetic that wraps around and numeric literals, and a subtype has neither.

A proof takes no room in the compiled program, so a `Percent` is stored exactly like a `Nat`.

## Coercion to the base type

A subtype value is accepted where the base type is expected: Lean inserts `.val` for you.

```lean
def addOne (n : Nat) : Nat := n + 1

#eval addOne half -- 51
```

It does not go the other way: a `Nat` never becomes a `Percent` without a proof.

## Other conditions, other failures

Any proposition can be the condition, and a smart constructor may explain a failure with `Except`.

```lean
abbrev Even := { n : Nat // n % 2 = 0 }

def mkEven (n : Nat) : Except String Even :=
  if h : n % 2 = 0 then .ok ⟨n, h⟩ else .error s!"{n} is odd"

#eval mkEven 4 -- Except.ok 4
#eval mkEven 3 -- Except.error "3 is odd"
```

## Keeping the proof through a computation

Going through the smart constructor again is always possible, and gives an `Option`.
When a computation always stays inside the subtype, a proof avoids the `Option`.
The tactic `omega`, from the `tactics` concept, proves facts of this kind, and it knows the property of `p` on its own.

```lean
def halve (p : Percent) : Percent := ⟨p.val / 2, by omega⟩

#eval halve half -- 25
```

## A structure with a proof field

A structure can carry proofs among its fields, which helps when the condition involves several values.

```lean
structure Span where
  low : Nat
  high : Nat
  ordered : low ≤ high

def week : Span := ⟨1, 7, by decide⟩

#eval week.high - week.low -- 6
```

## Parse, do not validate

A function that returns `Bool` for "is this valid?" forgets its answer at once: the value is still a plain `Nat`, and the next function cannot tell that it was checked.
A smart constructor returns the evidence together with the value, in the type.
Checking at the edge of a program, where data comes in, and passing subtypes everywhere else is a habit that removes a whole family of bugs.
