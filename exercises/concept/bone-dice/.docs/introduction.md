# Introduction

A pure function returns the same result every time it gets the same arguments.
A die does not.
Lean has two ways to get random numbers: an `IO` action, which may answer differently each time it runs, and a generator, which pure functions pass along.

## `IO.rand`

`IO.rand lo hi` is an action that returns a random `Nat` from `lo` to `hi`, with both ends included.

```lean
def rollDie : IO Nat :=
  IO.rand 1 6

#eval rollDie -- 4, or any other number from 1 to 6
```

Like every action, it can be used in a `do` block.

```lean
def rollTwice : IO Nat := do
  let first ← IO.rand 1 6
  let second ← IO.rand 1 6
  return first + second
```

## Seeds

The numbers are not truly random.
The program computes each one from the one before, and the first one from a starting number called the seed.
Whoever knows the seed knows every number that follows.

`IO.setRandSeed` sets the seed.
After the same seed, `IO.rand` returns the same numbers in the same order.

```lean
def sameAgain : IO (Nat × Nat) := do
  IO.setRandSeed 42
  let first ← IO.rand 1 6
  IO.setRandSeed 42
  let second ← IO.rand 1 6
  return (first, second)

#eval sameAgain -- (6, 6)
```

This is useful to play a game again exactly, or to test a function that uses random numbers.

## Generators

A pure function can use random numbers too, when it is given a generator.
A generator is an ordinary value of type `StdGen`, and `mkStdGen` makes one from a seed.

`randNat gen lo hi` returns a pair: a random number from `lo` to `hi`, and a new generator.

```lean
#eval (randNat (mkStdGen 42) 1 6).1 -- 6
#eval (randNat (mkStdGen 42) 1 6).1 -- 6
```

The same generator always gives the same number, because nothing in a pure function can change.
The next number comes from the new generator, so every step passes it on.

```lean
def twoRolls (gen : StdGen) : Nat × Nat × StdGen :=
  let (first, gen) := randNat gen 1 6
  let (second, gen) := randNat gen 1 6
  (first, second, gen)

#eval (twoRolls (mkStdGen 42)).1   -- 6
#eval (twoRolls (mkStdGen 42)).2.1 -- 4
```

Each `let` reuses the name `gen` for the newest generator, which makes it hard to use an old one by mistake.
A function that uses a generator returns the last one with its result, so that its caller can go on from there.

`randBool gen` returns a random `Bool` and a new generator in the same way.

## Picking from a list

To pick a random element, pick a random position.
The positions of a list go from `0` to its length minus `1`, and `xs[i]?` reads the element.

```lean
def pick (xs : List String) (gen : StdGen) : Option String × StdGen :=
  let (i, gen) := randNat gen 0 (xs.length - 1)
  (xs[i]?, gen)

#eval (pick ["red", "green", "blue"] (mkStdGen 42)).1 -- some "blue"
```
