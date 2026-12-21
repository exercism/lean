# About

Errors as values have a price.
Code that may fail at every step fills up with `match` expressions, each one nested in the one before.

```lean
def addStrings (a b : String) : Option Nat :=
  match a.toNat? with
  | none => none
  | some x =>
    match b.toNat? with
    | none => none
    | some y => some (x + y)
```

Two lines of this function do the work: read `a`, read `b`, add.
The rest says the same thing twice: if this step failed, stop and fail, and otherwise go on with its value.

A `do` block writes the steps one after another, and takes care of the stopping.

## `do` with `Option`

Here is the same function.

```lean
def addNumbers (a b : String) : Option Nat := do
  let x ← a.toNat?
  let y ← b.toNat?
  return x + y

#eval addNumbers "2" "3" -- some 5
#eval addNumbers "2" "x" -- none
```

The arrow is the new piece.
In an editor with Lean support you can type `←` as `\l`; everywhere, you can write `<-` instead.

`let x ← e` runs the step `e`, which is an option, and then one of two things happens.

| `e` is…  | what `let x ← e` does                              |
| -------- | -------------------------------------------------- |
| `some v` | `x` is `v`, and the block goes on to the next line |
| `none`   | the whole block is `none`, at once                 |

So after the arrow, `x` is a plain `Nat`, and not an option: the line has opened the wrapper, and has dealt with the empty case by leaving.

`return v` ends the block with a successful `v`.
The block has the type `Option Nat`, so `return x + y` gives `some (x + y)`.

### `←` and `:=`

A `do` block can still use a plain `let`.
The difference is whether the right side is a step that may fail, or an ordinary value.

```lean
def addAndDouble (a b : String) : Option Nat := do
  let x ← a.toNat?
  let y ← b.toNat?
  let sum := x + y
  return sum * 2

#eval addAndDouble "2" "3" -- some 10
```

`a.toNat?` is an `Option Nat`, so it needs the arrow to get at the number.
`x + y` is a `Nat` already, so it takes `:=`.
With `let x := a.toNat?`, `x` would be the option itself, unopened.

## `do` with `Except`

`do` works the same way with `Except`: the block stops at the first error, and that error is the result of the block.

`throw` fails with an error.
An `if` without `else` is allowed in a `do` block, which makes a check a single line.

```lean
def half (n : Nat) : Except String Nat := do
  if n % 2 != 0 then throw s!"{n} is odd"
  return n / 2

#eval half 10 -- Except.ok 5
#eval half 7  -- Except.error "7 is odd"
```

The names `throw` and `return` come from languages with exceptions, and the block reads like their code.
Underneath, nothing has changed: `throw e` is the value `.error e`, `return v` is `.ok v`, and a block that "stops" simply has that value as its result.

```lean
def halfTwice (n : Nat) : Except String Nat := do
  let first ← half n
  let second ← half first
  return second

#eval halfTwice 12 -- Except.ok 3
#eval halfTwice 6  -- Except.error "3 is odd"
```

For `6`, the first step gives `3`, the second step fails, and its error becomes the result of the whole block.

### `(← e)` inside an expression

Naming every intermediate result gets wordy.
`(← e)` runs `e` in the middle of an expression, and stands for its result.

```lean
def quarter (n : Nat) : Except String Nat := do
  half (← half n)

#eval quarter 12 -- Except.ok 3
```

The last line of a block may be a step itself, as here: its result is the result of the block, and no `return` is needed.

`pure v` is another way to write a successful `v`, and it also works outside of a `do` block.

```lean
#eval (pure 3 : Except String Nat) -- Except.ok 3
```

## Loops

Everything that you learned about loops works inside these `do` blocks too, including `let mut` and `for`.
An error inside the loop stops the whole block, not just the loop.

```lean
def sumOfHalves (xs : List Nat) : Except String Nat := do
  let mut total := 0
  for x in xs do
    total := total + (← half x)
  return total

#eval sumOfHalves [2, 4] -- Except.ok 3
#eval sumOfHalves [2, 5] -- Except.error "5 is odd"
```

`mapM` is `map` for a function that may fail.
It applies the function to every element of a list, and returns all the results, or the first error.

```lean
#eval [2, 4, 6].mapM half -- Except.ok [1, 2, 3]
#eval [2, 3, 6].mapM half -- Except.error "3 is odd"
```

With a plain `map`, the result would be a list of three `Except` values.
`mapM` gives one `Except` that holds a list.

## Catching errors

`try … catch` runs a computation, and recovers if it fails.

```lean
def halfOrZero (n : Nat) : Except String Nat :=
  try half n catch _ => pure 0

#eval halfOrZero 7 -- Except.ok 0
```

The name after `catch` is the error, so the handler can look at it.

```lean
def halfOrLength (n : Nat) : Except String Nat :=
  try half n catch message => pure message.length

#eval halfOrLength 7 -- Except.ok 8
```

## `return` leaves the block early

In a `do` block, `return` ends the whole block, wherever it stands.
That is different from `pure`, which is only a value, and it is why `return` inside a loop leaves the function.

```lean
def firstOdd (xs : List Nat) : Option Nat := do
  for x in xs do
    if x % 2 == 1 then return x
  none

#eval firstOdd [2, 5, 7] -- some 5
#eval firstOdd [2, 4]    -- none
```

## One block, one type

All the steps of a block must belong to the type of the block.
In a block of type `Except String Nat`, a step of type `Option Nat` is an error: the block would not know what error to use for `none`.
Convert the step first, for example with a `match`.

## Patterns with a way out

`let some x := e | fallback` matches a pattern, and leaves the block with the fallback when the pattern does not fit.

```lean
def parseAge (text : String) : Except String Nat := do
  let some age := text.toNat? | throw "not a number"
  return age

#eval parseAge "41" -- Except.ok 41
#eval parseAge "x"  -- Except.error "not a number"
```

## What `do` stands for

A `do` block is a notation, and Lean translates it into calls of a function named `bind`, the same `bind` that you met for options.
`addNumbers` is short for this:

```lean
def addNumbers' (a b : String) : Option Nat :=
  a.toNat?.bind (fun x =>
    b.toNat?.bind (fun y =>
      some (x + y)))

#eval addNumbers' "2" "3" -- some 5
```

The concept on monads takes this apart.
