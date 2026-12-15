# Introduction

Programs often pass a value through several functions, one after another.
Lean has operators that make this easier to write and to read.

```lean
def double (n : Nat) : Nat := n * 2
def addTen (n : Nat) : Nat := n + 10
def square (n : Nat) : Nat := n * n
```

With ordinary function calls, the last step is written first, and the parentheses pile up.

```lean
#eval square (addTen (double 3)) -- 256
```

## The pipeline operator `|>`

`x |> f` means `f x`.
It lets you write the steps in the order they happen, from left to right.

```lean
#eval 3 |> double |> addTen |> square -- 256
```

A pipeline can be split over several lines, with one step on each line.

```lean
def process (n : Nat) : Nat :=
  n
  |> double
  |> addTen
  |> square

#eval process 3 -- 256
```

## The backward pipeline `<|`

`f <| x` also means `f x`.
It is useful to avoid parentheses around a long last argument.

```lean
#eval square <| addTen <| double 3 -- 256
```

`<|` groups to the right, so this is `square (addTen (double 3))`.

## Composition with `∘`

`f ∘ g` is a new function that first applies `g`, then `f`.
So `(f ∘ g) x` means `f (g x)`.
In an editor with Lean support you can type `∘` as `\comp`.
Otherwise, copy the character, or write `Function.comp f g`, which means the same.

```lean
def doubleThenAddTen : Nat → Nat :=
  addTen ∘ double

#eval doubleThenAddTen 3 -- 16
```

Note the order: in `addTen ∘ double`, `double` happens first.

`|>` and `<|` work on a value, while `∘` builds a function without mentioning the value.
Use `∘` when you want to pass a combined function to another function.

```lean
def applyToFive (f : Nat → Nat) : Nat :=
  f 5

#eval applyToFive (square ∘ double) -- 100
```
