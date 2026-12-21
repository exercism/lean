# About

Sometimes there is no answer to give.
A search finds nothing, a list has no first element, a name is not in the phone book.

Many languages have a special value for this: `null`, `None`, `nil` or `undefined`.
It can turn up in place of any value, the type does not warn you, and forgetting to check for it is one of the most common ways for a program to crash.

Lean has no such value.
A `Nat` is always a number, and a `String` is always a text.
When a value may be missing, the type has to say so, with `Option`.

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

~~~~exercism/note
An `Option Nat` is not a `Nat`.
`findSeat 2 + 1` is an error, because `some 8` is a box with a number in it, and not a number.
The value has to be taken out first, and every way of taking it out makes you decide what happens when the box is empty.
That is the whole point: the check that is so easy to forget elsewhere cannot be forgotten here.
~~~~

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

Everything else that you can do with an option could be written with this `match`.
The functions below are shorter ways to write its most common forms.

## `if let`

When you only care about the `some` case, `if let` is shorter than `match`.

```lean
def seatOrZero (row : Nat) : Nat :=
  if let some seat := findSeat row then seat else 0

#eval seatOrZero 3  -- 12
#eval seatOrZero 30 -- 0
```

## Which case is it?

`isSome` and `isNone` check which case you have, without giving the value.

```lean
#eval (findSeat 2).isSome  -- true
#eval (findSeat 12).isNone -- true
```

A `match` is usually better than `isSome` followed by a second step that fetches the value, because the `match` does both at once.

## A default value: `getD`

`getD` returns the value inside an option, or a default value when there is none.

```lean
#eval (findSeat 2).getD 0  -- 8
#eval (findSeat 12).getD 0 -- 0
```

## Changing the value inside: `map`

`map` applies a function to the value inside an option, if there is one, and wraps the result in `some` again.
`none` stays `none`.

```lean
#eval (findSeat 2).map (· + 100)  -- some 108
#eval (findSeat 12).map (· + 100) -- none
```

Use it when the next step cannot fail.

## Chaining steps that may fail: `bind`

Often the next step may fail too.
Here is a second lookup, which takes a seat and may find a table:

```lean
def findTable (seat : Nat) : Option Nat :=
  if seat % 2 == 0 then some (seat / 2) else none
```

With `map`, the result would be an option inside an option, such as `some (some 4)`.
`bind` avoids that: it applies a function that itself returns an option, and gives back that option as it is.

```lean
#eval (findSeat 2).bind findTable  -- some 4
#eval (findSeat 12).bind findTable -- none
```

The chain gives a value only if both steps do.

| function | the function you pass returns… | result of `(some x).…` | result of `none.…` |
| -------- | ------------------------------ | ---------------------- | ------------------ |
| `map f`  | a plain value                  | `some (f x)`           | `none`             |
| `bind f` | an option                      | `f x`                  | `none`             |

## A second try: `<|>`

`a <|> b` is `a` if it holds a value, and `b` otherwise.
Read it as "or else".

```lean
#eval findSeat 12 <|> findSeat 1 -- some 4
#eval findSeat 1 <|> findSeat 2  -- some 4
```

## Keeping a value only if it passes a test

`filter` turns `some x` into `none` when `x` fails a test.

```lean
#eval (findSeat 2).filter (· > 5)  -- some 8
#eval (findSeat 2).filter (· > 50) -- none
```

## Taking the value by force

`get!` returns the value of a `some`, and stops the program with an error for a `none`.
It brings back the very problem that `Option` exists to prevent, so keep it for quick experiments.

## Options in the library

Many functions of the library return an option, and you will meet them in the next concepts: the first element of a list, the position of a character, a number read from a string.

```lean
#eval "42".toNat?  -- some 42
#eval "4x2".toNat? -- none
```

By convention, the name of a function that returns an option ends in `?`.
