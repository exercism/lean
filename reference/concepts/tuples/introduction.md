# Introduction

A tuple groups a fixed number of values together.
The values can have different types.

## Pairs

A pair is written with parentheses and a comma.
Its type is written with `×`, which you can type as `\x` or `\times` in an editor with Lean support.
Otherwise, copy the character, or write `Prod Nat String` for `Nat × String`.

```lean
def location : Nat × Nat := (3, 7)
def player : String × Nat := ("Ana", 12)
```

`.1` gets the first value of a pair, and `.2` gets the second.
`.fst` and `.snd` do the same.

```lean
#eval player.1     -- "Ana"
#eval player.2     -- 12
#eval location.snd -- 7
```

A function can return a pair, to return two values at once.

```lean
def divide (a b : Nat) : Nat × Nat :=
  (a / b, a % b)

#eval divide 17 5 -- (3, 2)
```

## Longer tuples

A tuple can have more than two values.

```lean
def book : String × Nat × Bool := ("Dune", 1965, true)
```

A longer tuple is really a pair whose second value is another tuple.
`String × Nat × Bool` means `String × (Nat × Bool)`.
So `book.1` is `"Dune"`, and `book.2.1` is `1965`.

```lean
#eval book.2.1 -- 1965
#eval book.2.2 -- true
```

## Taking tuples apart

`.1` and `.2` quickly get hard to read.
Instead, you can take a tuple apart with `let`, giving a name to each value.

```lean
def describeBook (b : String × Nat × Bool) : String :=
  let (title, year, available) := b
  if available then s!"{title} ({year})" else s!"{title} is not available"

#eval describeBook book -- "Dune (1965)"
```

The same works for the parameter of an anonymous function.

```lean
#eval (fun (a, b) => a * b) location -- 21
```

## Tuples in patterns

Tuples can also be used in the patterns of a `match`.

```lean
def classify (point : Nat × Nat) : String :=
  match point with
  | (0, 0) => "origin"
  | (0, _) => "on the vertical axis"
  | (_, 0) => "on the horizontal axis"
  | (x, y) => s!"at {x}, {y}"

#eval classify (0, 4) -- "on the vertical axis"
#eval classify (2, 5) -- "at 2, 5"
```
