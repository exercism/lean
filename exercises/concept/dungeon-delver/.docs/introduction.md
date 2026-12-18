# Introduction

Sometimes a value may be missing.
A search may find nothing, or a lookup may have no answer.
Lean represents this with the type `Option`.

An `Option Nat` is either:

- `some n`, which holds a `Nat` called `n`, or
- `none`, which holds nothing.

```lean
def findSeat (row : Nat) : Option Nat :=
  if row < 10 then some (row * 4) else none

#eval findSeat 2  -- some 8
#eval findSeat 12 -- none
```

`Option` works with any type: an `Option String` may hold a `String`, an `Option Bool` may hold a `Bool`, and so on.

`Option` is an inductive type, like the ones you have defined yourself, with the two constructors `some` and `none`.
Because the type says that the value may be missing, Lean makes sure that you handle the missing case.

## Matching on an option

`match` gets the value out of an option, and makes you say what happens when there is none.

```lean
def describeSeat (row : Nat) : String :=
  match findSeat row with
  | some seat => s!"seat {seat}"
  | none => "no seat"

#eval describeSeat 2  -- "seat 8"
#eval describeSeat 12 -- "no seat"
```

## `if let`

When you only care about the `some` case, `if let` is shorter than `match`.

```lean
def seatOrZero (row : Nat) : Nat :=
  if let some seat := findSeat row then seat else 0

#eval seatOrZero 3  -- 12
#eval seatOrZero 30 -- 0
```

## Useful functions

`getD` returns the value inside an option, or a default value when there is none.

```lean
#eval (findSeat 2).getD 0  -- 8
#eval (findSeat 12).getD 0 -- 0
```

`isSome` and `isNone` check which case you have.

```lean
#eval (findSeat 2).isSome  -- true
#eval (findSeat 12).isNone -- true
```

`map` applies a function to the value inside an option, if there is one.
`none` stays `none`.

```lean
#eval (findSeat 2).map (· + 100)  -- some 108
#eval (findSeat 12).map (· + 100) -- none
```

`bind` chains two steps that may each fail.
It applies a function that returns an option to the value inside, if there is one.

```lean
def findTable (seat : Nat) : Option Nat :=
  if seat % 2 == 0 then some (seat / 2) else none

#eval (findSeat 2).bind findTable  -- some 4
#eval (findSeat 12).bind findTable -- none
```

`<|>` returns the first option if it holds a value, and the second one otherwise.

```lean
#eval findSeat 12 <|> findSeat 1 -- some 4
#eval findSeat 1 <|> findSeat 2  -- some 4
```
