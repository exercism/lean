# Introduction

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
