# About

So far, functions took numbers, booleans and strings, and returned them.
In Lean, a function is a value too.
You can pass a function to another function, return a function from a function, and give a function a name with `let`, like any other value.

Why would you want to?
Because it lets you write the general shape of a computation once, and fill in the varying step later.
"Do this twice", "do this to every element" and "do this, but never go above a limit" are all shapes that take the "this" as an argument.

## Function types

Every value has a type, so a function has one too.
The type of a function that takes a `Nat` and returns a `Nat` is written `Nat → Nat`.
You can type `→` as `->`.

A function can have a parameter of a function type.
A function that takes or returns other functions is called a **higher-order function**.

```lean
def applyToTen (f : Nat → Nat) : Nat :=
  f 10

def double (n : Nat) : Nat :=
  n * 2

#eval applyToTen double -- 20
```

`applyToTen` does not know what `f` does.
It only knows that `f` takes a `Nat` and returns a `Nat`, and that is enough to call it.

In the call `applyToTen double`, the name `double` stands alone, with no argument after it.
It is not called there: the function itself is handed over, and `applyToTen` calls it later, with `10`.

## Anonymous functions

Often the function to hand over is small, and used only once.
`fun` creates a function without giving it a name.
Write the parameter, then `=>`, then the result.

```lean
#eval applyToTen (fun n => n + 1) -- 11
```

Other languages call this a lambda, or an arrow function: it is `lambda n: n + 1` in Python, and `n => n + 1` in JavaScript.

You can give the parameter a type, and a function can have several parameters.

```lean
#eval (fun (a b : Nat) => a * b) 3 4 -- 12
```

For short functions, Lean has an even shorter form.
In `(· + 1)`, the `·` marks where the argument goes, so `(· + 1)` means `fun n => n + 1`.
The parentheses are a part of the notation.
In an editor with Lean support you can type `·` as `\.`; otherwise write a plain dot, as in `(. + 1)`.

```lean
#eval applyToTen (· * 3) -- 30
```

## Returning functions

A function can also return a function.
The return type is then a function type.

```lean
def multiplier (factor : Nat) : Nat → Nat :=
  fun n => n * factor

#eval applyToTen (multiplier 5) -- 50
#eval multiplier 5 7            -- 35
```

`multiplier 5` is a function that multiplies by `5`.
The `fun` remembers the `factor` that it was created with, even after `multiplier` has returned.

The last line shows that the result can be called right away: `multiplier 5 7` is `(multiplier 5) 7`.

## Every function takes one argument at a time

That last line holds a surprise.
`multiplier` was defined with one parameter, and it was just called with two arguments, as if it had two.

Lean makes no difference between the two.
A function with two parameters, such as

```lean
def add (a b : Nat) : Nat :=
  a + b
```

has the type `Nat → Nat → Nat`.
The arrows group to the right, so this type means `Nat → (Nat → Nat)`.
In other words, `add` takes one `Nat` and returns a function, which takes another `Nat` and returns the sum.
This is called **currying**.

| expression | type              | what it is                           |
| ---------- | ----------------- | ------------------------------------ |
| `add`      | `Nat → Nat → Nat` | a function that waits for two `Nat`s |
| `add 5`    | `Nat → Nat`       | a function that waits for one `Nat`  |
| `add 5 3`  | `Nat`             | the number `8`                       |

So you can give `add` just one argument.
The result is a function that waits for the second one.
This is called **partial application**.

```lean
def addFive : Nat → Nat :=
  add 5

#eval addFive 3            -- 8
#eval applyToTen (add 100) -- 110
```

This is also why arguments are separated by spaces, and not by commas between parentheses: `add 5 3` gives `add` its arguments one after the other.

## Two ways to write the same function

Because of currying, parameters before the colon and arrows after it are interchangeable.
These three definitions have the same type, `Nat → Nat → Nat`, and do the same.

```lean
def add1 (a b : Nat) : Nat :=
  a + b

def add2 (a : Nat) : Nat → Nat :=
  fun b => a + b

def add3 : Nat → Nat → Nat :=
  fun a b => a + b

#eval add1 2 3 -- 5
#eval add2 2 3 -- 5
#eval add3 2 3 -- 5
```

## More about `·`

A `·` stands for one parameter, and each further `·` for a further one, from left to right.

```lean
#eval (· + ·) 3 4   -- 7
#eval (· - 1) 10    -- 9
#eval (10 - ·) 1    -- 9
#eval (add · 100) 5 -- 105
```

The function ends at the nearest pair of parentheses around the `·`.
So `(· + 1) * 2` is not a function that adds one and doubles, and Lean rejects it.
For anything longer than one operation, `fun` is clearer.

## Operators as functions

An operator between parentheses with dots on both sides is a function of two arguments, as above.
Each operator also has a named function, such as `Nat.add` and `Nat.mul`.

```lean
#eval Nat.add 2 3            -- 5
#eval applyToTen (Nat.mul 4) -- 40
```

## Functions cannot be shown or compared

`#eval double` is an error: Lean has no way to print a function.
Two functions cannot be compared with `==` either.
A function can only be called.
