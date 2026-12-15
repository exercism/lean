# Introduction

Code that may fail at every step quickly fills up with `match` expressions.

```lean
def addStrings (a b : String) : Option Nat :=
  match a.toNat? with
  | none => none
  | some x =>
    match b.toNat? with
    | none => none
    | some y => some (x + y)
```

A `do` block writes the same steps one after another, and stops at the first failure.

## `do` with `Option`

Inside a `do` block for `Option`, `let x ← e` runs `e`.
In an editor with Lean support you can type `←` as `\l`; everywhere, you can write `<-` instead.
If `e` is `none`, the whole block returns `none` at once.
If it is `some v`, then `x` is `v`, and the block goes on.

```lean
def addNumbers (a b : String) : Option Nat := do
  let x ← a.toNat?
  let y ← b.toNat?
  return x + y

#eval addNumbers "2" "3" -- some 5
#eval addNumbers "2" "x" -- none
```

`return v` ends the block with a successful `v`: here, `some (x + y)`.

## `do` with `Except`

`do` works the same way with `Except`: the block stops at the first error.
`throw` fails with an error.

```lean
def half (n : Nat) : Except String Nat := do
  if n % 2 != 0 then throw s!"{n} is odd"
  return n / 2

#eval half 10 -- Except.ok 5
#eval half 7  -- Except.error "7 is odd"
```

`(← e)` runs `e` in the middle of an expression, and uses its result.

```lean
def quarter (n : Nat) : Except String Nat := do
  half (← half n)

#eval quarter 12 -- Except.ok 3
#eval quarter 6  -- Except.error "3 is odd"
```

`pure v` is another way to write a successful `v`, outside of a `do` block too.

```lean
#eval (pure 3 : Except String Nat) -- Except.ok 3
```

## Catching errors

`try … catch` runs a computation, and recovers if it fails.

```lean
def halfOrZero (n : Nat) : Except String Nat :=
  try half n catch _ => pure 0

#eval halfOrZero 7 -- Except.ok 0
```

## Loops

Everything you learned about loops works inside these `do` blocks too, including `let mut` and `for`.
An error inside the loop stops the whole block.

```lean
def sumOfHalves (xs : List Nat) : Except String Nat := do
  let mut total := 0
  for x in xs do
    total := total + (← half x)
  return total

#eval sumOfHalves [2, 4] -- Except.ok 3
#eval sumOfHalves [2, 5] -- Except.error "5 is odd"
```

`mapM` applies a function that may fail to every element of a list.
It returns all the results, or the first error.

```lean
#eval [2, 4, 6].mapM half -- Except.ok [1, 2, 3]
#eval [2, 3, 6].mapM half -- Except.error "3 is odd"
```
