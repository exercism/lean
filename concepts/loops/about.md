# About

The last concepts repeated work with recursion and with the functions of `List`.
Some algorithms, though, are easiest to describe as a list of steps: start with a total of zero, go through the values, add each one, stop when you see a zero.

Lean lets you write them in that style too, with variables and loops, inside an ordinary function.
Nothing about the language changes: the function still takes arguments and returns a value, and no one outside can tell how it was written.
Lean translates the steps into the functional code that you would otherwise write by hand.

## `Id.run do`

A `do` block is a sequence of steps, one per line.
`Id.run do` runs those steps and gives back the final result.
`return` says what that result is.

```lean
def area (width height : Nat) : Nat := Id.run do
  let size := width * height
  return size

#eval area 3 4 -- 12
```

For now, read `Id.run do` as one keyword that means "the body is written as steps".
Later concepts show other kinds of `do` blocks, and explain what `Id` is.

Everything in the rest of this concept works only inside a `do` block.

## Mutable variables

Inside a `do` block, `let mut` declares a variable that can be given a new value with `:=`.

```lean
def countdown : Nat := Id.run do
  let mut n := 10
  n := n - 3
  n := n * 2
  return n

#eval countdown -- 14
```

Note the two forms: `let mut n := 10` declares the variable, and `n := n - 3`, without `let`, gives it a new value.
A plain `let`, without `mut`, still defines a name that cannot be reassigned.

The values themselves are still immutable.
`n := n - 3` does not change the number `10`: it makes the name `n` refer to a new number.
Nothing outside the `do` block can see the change.

## `for` loops

`for x in xs do` runs its body once for each element of a list.

```lean
def sumOfSquares (xs : List Nat) : Nat := Id.run do
  let mut total := 0
  for x in xs do
    total := total + x * x
  return total

#eval sumOfSquares [1, 2, 3] -- 14
```

The body is the indented block under the `for`.
The `return` is not indented, so it comes after the loop.

A range gives a loop over numbers.

| range    | counts                                 | for `n = 4`  |
| -------- | -------------------------------------- | ------------ |
| `0...n`  | from `0` up to, but not including, `n` | `0, 1, 2, 3` |
| `1...=n` | from `1` up to and including `n`       | `1, 2, 3, 4` |

```lean
def factorial (n : Nat) : Nat := Id.run do
  let mut result := 1
  for i in 1...=n do
    result := result * i
  return result

#eval factorial 5 -- 120
```

## `while` loops

`while` repeats its body as long as a condition holds.
Use it when you cannot say in advance how many rounds there will be.

```lean
def halvings (n : Nat) : Nat := Id.run do
  let mut value := n
  let mut steps := 0
  while value > 1 do
    value := value / 2
    steps := steps + 1
  return steps

#eval halvings 100 -- 6
```

Lean does not check that a `while` loop finishes.
If the condition never becomes false, the program runs forever.

## Leaving a loop early

Inside a loop, `continue` skips to the next round, and `break` leaves the loop.

An `if` without an `else` is allowed inside a `do` block.
There, an `if` is a step, and not a value: when the condition is false, nothing happens.

```lean
def sumUntilZero (xs : List Nat) : Nat := Id.run do
  let mut total := 0
  for x in xs do
    if x == 0 then break
    if x % 2 == 1 then continue
    total := total + x
  return total

#eval sumUntilZero [2, 3, 4, 0, 6] -- 6
```

`return` leaves the whole function at once, even from the middle of a loop.

```lean
def firstAbove (limit : Nat) (xs : List Nat) : Option Nat := Id.run do
  for x in xs do
    if x > limit then return some x
  return none

#eval firstAbove 10 [4, 12, 30] -- some 12
#eval firstAbove 50 [4, 12, 30] -- none
```

## Building a list in a loop

A mutable variable can hold a list.
`++` with a list of one element adds a value at the end.

```lean
def squaresUpTo (n : Nat) : List Nat := Id.run do
  let mut squares := []
  for i in 1...=n do
    squares := squares ++ [i * i]
  return squares

#eval squaresUpTo 4 -- [1, 4, 9, 16]
```

On a long list, each `++` walks the whole list so far.
It is faster to add at the front with `::` and to reverse at the end, or to use an array, which a later concept covers.

## Loops, folds or recursion?

All three can do the same work, and a `for` loop with one mutable variable is exactly a `foldl`.

```lean
def total (xs : List Nat) : Nat :=
  xs.foldl (fun acc x => acc + x) 0

#eval total [1, 2, 3] -- 6
```

As a rule of thumb, use `map`, `filter` and the like when one of them says what you mean, a loop when there are several variables or an early exit, and recursion when the data itself is recursive, like a tree.

## Ranges with a step

`for i in [0:10:2] do` counts `0, 2, 4, 6, 8`: the three numbers are the start, the limit, which is not included, and the step.
`[0:n]` is an older way to write `0...n`.

```lean
def evensBelow (n : Nat) : List Nat := Id.run do
  let mut found := []
  for i in [0:n:2] do
    found := found ++ [i]
  return found

#eval evensBelow 7 -- [0, 2, 4, 6]
```

## Two lists at once

A `for` loop can go through two collections together, and stops at the end of the shorter one.

```lean
def dot (xs ys : List Nat) : Nat := Id.run do
  let mut sum := 0
  for x in xs, y in ys do
    sum := sum + x * y
  return sum

#eval dot [1, 2, 3] [4, 5, 6] -- 32
```

## No `+=`

Lean has no `+=` or `++` for variables.
An update is always written in full, as in `total := total + x`.

## `return` outside a `do` block

`return` belongs to `do` blocks.
In an ordinary function body, there is nothing to return from: the body is an expression, and its value is the result.
