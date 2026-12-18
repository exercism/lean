# Introduction

In Lean, functions are values.
You can pass a function to another function, return a function from a function, and give a function a name with `let`, like any other value.

## Function types

The type of a function that takes a `Nat` and returns a `Nat` is written `Nat → Nat`.
You can type `→` as `->`.

A function can have a parameter of a function type.
A function that takes or returns other functions is called a higher-order function.

```lean
def applyToTen (f : Nat → Nat) : Nat :=
  f 10

def double (n : Nat) : Nat :=
  n * 2

#eval applyToTen double -- 20
```

## Anonymous functions

`fun` creates a function without giving it a name.
Write the parameter, then `=>`, then the result.

```lean
#eval applyToTen (fun n => n + 1) -- 11
```

You can give the parameter a type, and a function can have several parameters.

```lean
#eval (fun (a b : Nat) => a * b) 3 4 -- 12
```

For short functions, Lean has an even shorter form.
In `(· + 1)`, the `·` marks where the argument goes, so `(· + 1)` means `fun n => n + 1`.
In an editor with Lean support you can type `·` as `\.`; otherwise write a plain dot, as in `(. + 1)`.

```lean
#eval applyToTen (· * 3) -- 30
```

## Returning functions

A function can also return a function.

```lean
def multiplier (factor : Nat) : Nat → Nat :=
  fun n => n * factor

#eval applyToTen (multiplier 5) -- 50
#eval multiplier 5 7            -- 35
```

## Every function takes one argument at a time

A function with two parameters, such as

```lean
def add (a b : Nat) : Nat :=
  a + b
```

has the type `Nat → Nat → Nat`.
The arrows group to the right, so this type means `Nat → (Nat → Nat)`.
In other words, `add` takes one `Nat` and returns a function, which takes another `Nat` and returns the sum.
This is called currying.

So you can give `add` just one argument.
The result is a function that waits for the second one.
This is called partial application.

```lean
def addFive : Nat → Nat :=
  add 5

#eval addFive 3            -- 8
#eval applyToTen (add 100) -- 110
```
