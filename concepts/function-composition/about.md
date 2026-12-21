# About

Programs often pass a value through several functions, one after another.
Lean has operators that make this easier to write and to read.

```lean
def double (n : Nat) : Nat := n * 2
def addTen (n : Nat) : Nat := n + 10
def square (n : Nat) : Nat := n * n
```

With ordinary function calls, the last step is written first, and the parentheses pile up.
To follow the value, you have to read from the inside out.

```lean
#eval square (addTen (double 3)) -- 256
```

## The pipeline operator `|>`

`x |> f` means `f x`.
It lets you write the steps in the order in which they happen, from left to right.

```lean
#eval 3 |> double |> addTen |> square -- 256
```

Here is the value on its way through the pipeline:

| step     | value |
| -------- | ----- |
| start    | `3`   |
| `double` | `6`   |
| `addTen` | `16`  |
| `square` | `256` |

A pipeline can be split over several lines, with one step on each line.

```lean
def process (n : Nat) : Nat :=
  n
  |> double
  |> addTen
  |> square

#eval process 3 -- 256
```

A step can be any function of one argument, including an anonymous one such as `(· + 1)`.

## The backward pipeline `<|`

`f <| x` also means `f x`, with the function on the left.
Everything to the right of `<|` is its argument, so it saves the parentheses around a long last argument.

```lean
#eval square <| addTen <| double 3 -- 256
#eval double <| 3 + 4              -- 14
```

`<|` groups to the right, so the first line is `square (addTen (double 3))`.
The second line is `double (3 + 4)`.

## Composition with `∘`

The two pipelines need a value to start from.
Sometimes there is no value yet: you only want to say "first double, then add ten" and get a function.

`f ∘ g` is a new function that first applies `g`, then `f`.
So `(f ∘ g) x` means `f (g x)`.
In an editor with Lean support you can type `∘` as `\comp`.
Otherwise, copy the character, or write `Function.comp f g`, which means the same.

```lean
def doubleThenAddTen : Nat → Nat :=
  addTen ∘ double

#eval doubleThenAddTen 3 -- 16
```

~~~~exercism/caution
A composition is read from right to left.
In `addTen ∘ double`, `double` happens first, as in the call `addTen (double x)` that it stands for.
A pipeline with `|>` names the same steps in the opposite order: `x |> double |> addTen`.
~~~~

`doubleThenAddTen` has no parameter before its colon.
Its type, `Nat → Nat`, says that it is a function, and the composition is that function.

Use `∘` when you want to pass a combined function to another function.

```lean
def applyToFive (f : Nat → Nat) : Nat :=
  f 5

#eval applyToFive (square ∘ double) -- 100
```

## Which one to use

| notation  | means      | use it when…                                         |
| --------- | ---------- | ---------------------------------------------------- |
| `x \|> f` | `f x`      | a value goes through several steps in order          |
| `f <\| x` | `f x`      | the last argument is long, and parentheses pile up   |
| `f ∘ g`   | a function | you need the combined function itself, with no value |

## Types must line up

In `f ∘ g`, the result of `g` is the argument of `f`, so the result type of `g` must be the parameter type of `f`.
The functions do not all need the same type.

```lean
def isBig (n : Nat) : Bool :=
  n > 100

def squareIsBig : Nat → Bool :=
  isBig ∘ square

#eval squareIsBig 11 -- true
#eval squareIsBig 9  -- false
```

`square ∘ isBig` is rejected: `isBig` returns a `Bool`, and `square` wants a `Nat`.

## Pipelines and functions of several arguments

A step of a pipeline receives the value as its last argument.
To use a function of two arguments as a step, give it its first argument.

```lean
def add (a b : Nat) : Nat :=
  a + b

#eval 3 |> add 10 |> double -- 26
```

## Pipelines with dot notation

`x |>.f` calls `f` with dot notation on the result so far, which fits functions such as those of `String`.

```lean
#eval "lean" |>.capitalize |>.push '!' -- "Lean!"
```

## Precedence

`|>` and `<|` bind more loosely than any arithmetic operator, so `3 + 4 |> double` doubles `7`.
`∘` binds more tightly than they do, and more loosely than a function call.
