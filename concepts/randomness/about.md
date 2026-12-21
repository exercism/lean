# About

Games roll dice, quizzes shuffle their questions, and tests try a function on inputs that nobody picked by hand.
All of them need random numbers.

Random numbers do not fit well with what you know about functions.
A pure function returns the same result every time it gets the same arguments, and a die that always shows a four is not much of a die.

Lean has two answers to this.
One is an `IO` action, which may give a different number each time it runs.
The other is a **generator**: an ordinary value that pure functions pass along, and that makes randomness repeatable.

## `IO.rand`

`IO.rand lo hi` is an action that returns a random `Nat` from `lo` to `hi`, with both ends included.

```lean
def rollDie : IO Nat :=
  IO.rand 1 6

#eval rollDie -- 4, or any other number from 1 to 6
```

`rollDie` is not a number.
It is a description of something to do, "roll a die", and running it twice may give two different numbers.
That is exactly what an action is for, and why a random number cannot be a plain value.

Like every action, it can be used in a `do` block.

```lean
def rollTwice : IO Nat := do
  let first ← IO.rand 1 6
  let second ← IO.rand 1 6
  return first + second
```

## Seeds

A computer cannot throw dice.
The numbers that `IO.rand` returns are **pseudo-random**: they look random, but the program computes each one from the one before it.

Think of a very long list of numbers that looks completely jumbled.
The program reads the list from some starting point, one number after the other.
The starting point is chosen by a number called the **seed**.
Whoever knows the seed knows every number that follows.

Normally, the seed is different each time the program starts, so the numbers are different too.
`IO.setRandSeed` sets the seed by hand.
After the same seed, `IO.rand` returns the same numbers, in the same order.

```lean
def sameAgain : IO (Nat × Nat) := do
  IO.setRandSeed 42
  let first ← IO.rand 1 6
  IO.setRandSeed 42
  let second ← IO.rand 1 6
  return (first, second)

#eval sameAgain -- (6, 6)
```

Both rolls are the first number after the seed `42`, so they are equal, on every run.

This sounds like a flaw, and it is a feature.
A game that went wrong can be played again exactly, to find the mistake.
A test can check a function that uses random numbers, because the numbers are known in advance.

## Generators

A pure function cannot run an action, but it can still use random numbers, when it is given a generator.
A generator is an ordinary value of type `StdGen`.
It stands for "the place in the list where we are now", and `mkStdGen` makes one from a seed.

`randNat gen lo hi` takes a generator and a range.
It returns a pair: a random number from `lo` to `hi`, and a **new generator**, which stands for the next place in the list.

```lean
#eval (randNat (mkStdGen 42) 1 6).1 -- 6
#eval (randNat (mkStdGen 42) 1 6).1 -- 6
```

The same generator gives the same number, every time.
It has to: `randNat` is a pure function, and nothing can change behind its back.

So the generator that went in is used up.
The next number has to come from the new generator, and every step has to pass it on to the next.

```lean
def twoRolls (gen : StdGen) : Nat × Nat × StdGen :=
  let (first, gen) := randNat gen 1 6
  let (second, gen) := randNat gen 1 6
  (first, second, gen)

#eval (twoRolls (mkStdGen 42)).1   -- 6
#eval (twoRolls (mkStdGen 42)).2.1 -- 4
```

Follow the generator through `twoRolls`:

| Line             | Uses the generator      | Gives                                 |
| ---------------- | ----------------------- | ------------------------------------- |
| first `randNat`  | the one that was passed | `6`, and a second generator           |
| second `randNat` | the second generator    | `4`, and a third generator            |
| last line        | none                    | both numbers, and the third generator |

Each `let` reuses the name `gen` for the newest generator.
This hides the old one, which makes it hard to use it again by mistake.

~~~~exercism/caution
The classic mistake is to use the same generator twice.
The result is the same "random" number twice, and no error tells you so.
Whenever you call `randNat`, take the generator from its result, and use that one from then on.
~~~~

A function that uses a generator also returns the last one, next to its result, as `twoRolls` does.
Its caller can then go on from there, and the chain is never broken.

## Picking from a list

To pick a random element of a list, pick a random position.
The positions go from `0` to the length minus `1`, and `xs[i]?` reads the element at a position.

```lean
def pick (xs : List String) (gen : StdGen) : Option String × StdGen :=
  let (i, gen) := randNat gen 0 (xs.length - 1)
  (xs[i]?, gen)

#eval (pick ["red", "green", "blue"] (mkStdGen 42)).1 -- some "blue"
```

The result is an `Option`, because an empty list has no element to pick.

## Which one to use

| You are writing                                      | Use                       |
| ---------------------------------------------------- | ------------------------- |
| an action, where a different result each run is fine | `IO.rand`                 |
| a pure function, or anything that must be repeatable | a generator, passed along |

## Other random values

`randBool gen` returns a random `Bool` and a new generator, in the same way as `randNat`.

```lean
#eval (randBool (mkStdGen 42)).1 -- true
```

Other kinds of values are built from numbers: a random letter is a random position in the alphabet, and a random element of a list is a random index, as in `pick`.

## Two generators from one

Sometimes two parts of a program each need random numbers, and passing one generator through both is awkward.
`stdSplit` turns one generator into two, which then give different numbers.

```lean
def twoStreams : Nat × Nat :=
  let (left, right) := stdSplit (mkStdGen 42)
  ((randNat left 1 6).1, (randNat right 1 6).1)

#eval twoStreams -- (6, 5)
```

## The generator as a state

Passing a generator in and out of every function is the pattern that the `state` concept automates.
With `StateM StdGen`, the generator is the state, one small function does the passing, and every other function is a plain `do` block.

```lean
def roll : StateM StdGen Nat := do
  let (n, gen) := randNat (← get) 1 6
  set gen
  return n

def twoDice : StateM StdGen (Nat × Nat) := do
  let first ← roll
  let second ← roll
  return (first, second)

#eval twoDice.run' (mkStdGen 42) -- (6, 4)
```

The numbers are those of `twoRolls`, and nobody can reuse an old generator, because no function ever holds one.

## Not for secrets

Pseudo-random numbers are predictable by design: whoever learns the seed, or sees enough of the numbers, can compute the rest.
That is fine for a game or a test, and dangerous for a password, a key or a token.

For those, ask the operating system, which collects randomness from outside the program.
`IO.getRandomBytes n` returns `n` such bytes, as a `ByteArray`.

```lean
def tokenSize : IO Nat := do
  let token ← IO.getRandomBytes 16
  return token.size

#eval tokenSize -- 16
```

## How `IO.rand` relates to generators

`IO.rand` is not a second source of randomness.
The program keeps one generator in a mutable reference, and `IO.rand` takes a number from it and stores the new generator back.
`IO.setRandSeed n` replaces that generator by `mkStdGen n`, which is why the two give the same numbers for the same seed.
