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

## Tuples in patterns

Tuples can also be used in the patterns of a `match`.

```lean
def scoreLine (score : Nat × Nat) : String :=
  match score with
  | (0, 0) => "no goals yet"
  | (home, 0) => s!"home team leads by {home}"
  | (0, away) => s!"away team leads by {away}"
  | (home, away) => s!"{home} to {away}"

#eval scoreLine (0, 2) -- "away team leads by 2"
#eval scoreLine (3, 1) -- "3 to 1"
```

## Naming a type

A type such as `String × Int × Int` says little about what its values mean.
`abbrev` gives a type a second name.

```lean
abbrev Position := Int × Int
abbrev Landmark := String × Position

def mill : Landmark := ("mill", 2, 9)

#eval mill.2 -- (2, 9)
```

Both names stand for the same type: a `Position` works wherever an `Int × Int` does, and the other way around.
A type can also be named with `def`, but Lean then treats the name as a new type in some places, which `abbrev` never does.
