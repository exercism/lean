# Introduction

`<$>` applies a function to the value inside a functor.
That works for a function of one argument.
An applicative functor, or applicative for short, also handles functions of several arguments, when every argument is inside the functor.

## `<*>`

Take a function of two arguments, and map it over an option.
The function receives its first argument, and what is left is a function inside an option, which waits for the second.

```lean
#check (· + ·) <$> some 1 -- … : Option (Nat → Nat)
```

`<*>` applies a function inside a functor to a value inside a functor.

```lean
#eval (· + ·) <$> some 1 <*> some 2 -- some 3
#eval (· + ·) <$> some 1 <*> none   -- none
```

This reads as an ordinary call with `<$>` and `<*>` between its parts: the function, then one wrapped value for each argument.
It is a short way to build a structure from parts that may be missing.

```lean
structure Point where
  x : Nat
  y : Nat
  deriving Repr

#eval Point.mk <$> "3".toNat? <*> "4".toNat? -- some { x := 3, y := 4 }
#eval Point.mk <$> "3".toNat? <*> "x".toNat? -- none
```

## `pure`

`pure` puts a plain value inside the functor, and adds nothing else.

```lean
#eval (pure 5 : Option Nat)   -- some 5
#eval pure (· + 1) <*> some 2 -- some 3
```

## The `Applicative` class

A type with `pure` and `<*>` is an instance of the class `Applicative`.
The method behind `<*>` is called `seq`.
Every applicative is a functor: once an instance defines `pure` and `seq`, `<$>` works too.

Here is a value that comes with notes on how it was obtained:

```lean
structure Noted (α : Type) where
  notes : List String
  value : α
  deriving Repr

instance : Applicative Noted where
  pure x := { notes := [], value := x }
  seq f x :=
    let second := x ()
    { notes := f.notes ++ second.notes, value := f.value second.value }

def measured (name : String) (n : Nat) : Noted Nat :=
  { notes := [s!"measured {name}"], value := n }

#eval Point.mk <$> measured "x" 3 <*> measured "y" 4
-- { notes := ["measured x", "measured y"], value := { x := 3, y := 4 } }
```

The second argument of `seq` is not a value but a function that takes `()` and returns the value, so `seq` calls it with `x ()`.
This lets an instance skip the work of the second part when the first part already decides the result, as `Option` does after a `none`.

## Applicatives and monads

Every monad is an applicative, so `<*>` works for `Option`, `Except` and `IO`.
For them, these two functions do the same:

```lean
def addBoth (a b : Option Nat) : Option Nat := do
  let x ← a
  let y ← b
  return x + y

def addBoth' (a b : Option Nat) : Option Nat :=
  (· + ·) <$> a <*> b
```

A `do` block can do more: a later step may depend on the result of an earlier one.
With `<*>`, all the parts are fixed before any of them is looked at.

Because an applicative promises less, more types can be one.
`Except` stops at the first error, since a later step might need the value that is missing.
An applicative never has that problem, so it can look at every part, and report all the errors instead of the first.

## `mapA`

`List.mapA` applies a function that returns an applicative to every element of a list, and combines the results into one list inside the applicative.

```lean
#eval [1, 2, 3].mapA (fun n => if n > 0 then some (n * 10) else none) -- some [10, 20, 30]
#eval [1, 0, 3].mapA (fun n => if n > 0 then some (n * 10) else none) -- none

#eval ["x", "yy"].mapA (fun name => measured name name.length)
-- { notes := ["measured x", "measured yy"], value := [1, 2] }
```
