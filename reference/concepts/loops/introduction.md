# Introduction

Lean is a functional language, but some algorithms are easiest to write as a list of steps.
Lean lets you write them in that style too, inside an ordinary function.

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

The values themselves are still immutable.
`n := n - 3` does not change the number `10`; it makes the name `n` refer to a new number.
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

A range gives a loop over numbers.
`0...n` counts from `0` up to, but not including, `n`.
`1...=n` counts from `1` up to and including `n`.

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
An `if` without an `else` is allowed inside a `do` block: when the condition is false, nothing happens.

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
