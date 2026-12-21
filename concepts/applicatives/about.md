# About

`<$>` applies a function to a value that sits inside a container, such as an option.
That is enough for a function of one argument.

Now suppose that a form has two fields, a width and a height, and that either may be missing.
You have two options, and a function of two arguments to apply to them.

```lean
def area (width height : Nat) : Nat :=
  width * height

def width : Option Nat := some 3
def height : Option Nat := some 4
```

`area <$> width` is a start, but it only supplies the first argument.
Something has to supply the second one, which is inside an option as well.
An **applicative functor**, or applicative for short, is a functor that can do this.

## A function inside a container

Remember that a function of two arguments takes them one at a time.
`area 3` is a function too: it still waits for a height.

So mapping `area` over `some 3` gives a function inside an option.
`#check` shows the type:

```lean
#check area <$> width -- area <$> width : Option (Nat → Nat)
```

This is `some (area 3)`: an option that holds a function.
`<$>` cannot help any further, because it wants a plain function on its left, and this one is wrapped.

## `<*>`

`<*>` is the operator for exactly this case.
It takes a function inside a container on its left, a value inside a container on its right, and applies one to the other.

```lean
#eval area <$> width <*> height -- some 12
#eval area <$> width <*> none   -- none
#eval area <$> none <*> height  -- none
```

Here are the two steps of the first line:

| Step | Expression                 | Value           |
| ---- | -------------------------- | --------------- |
| 1    | `area <$> width`           | `some (area 3)` |
| 2    | `some (area 3) <*> height` | `some 12`       |

For `Option`, `<*>` gives a result only if both sides hold something.

The whole line reads like the plain call `area 3 4`, with `<$>` after the function and `<*>` between the arguments.
The pattern grows with the function: one more argument, one more `<*>`.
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

Sometimes one of the arguments is a plain value, and not inside a container at all.
`pure` wraps it, in the way that adds nothing: for `Option`, `pure 5` is `some 5`.

```lean
#eval (pure 5 : Option Nat)      -- some 5
#eval area <$> width <*> pure 10 -- some 30
#eval pure (· + 1) <*> some 2    -- some 3
```

## The `Applicative` class

A type with `pure` and `<*>` is an instance of the class `Applicative`.
The method behind `<*>` is called `seq`.
Every applicative is a functor: once an instance defines `pure` and `seq`, Lean builds `<$>` from them.

To write an instance, answer two questions.

1. What does `pure` wrap a value in, so that nothing is added?
2. When a wrapped function meets a wrapped value, what happens to the wrapping of each?

Here is a value that comes with notes on how it was obtained:

```lean
structure Noted (α : Type) where
  notes : List String
  value : α
  deriving Repr
```

For `Noted`, the answers are short.
`pure` adds no notes.
`seq` applies the function to the value, and keeps the notes of both sides, in order.

```lean
instance : Applicative Noted where
  pure x := { notes := [], value := x }
  seq f x :=
    let second := x ()
    { notes := f.notes ++ second.notes, value := f.value second.value }

def measured (name : String) (n : Nat) : Noted Nat :=
  { notes := [s!"measured {name}"], value := n }

#eval area <$> measured "width" 3 <*> measured "height" 4
-- { notes := ["measured width", "measured height"], value := 12 }
```

Nobody wrote code to collect the notes in the last line: `seq` did it between the arguments.

~~~~exercism/note
The second argument of `seq` is not the wrapped value itself.
It is a function that takes `()` and returns the wrapped value, so `seq` gets it with `x ()`.

This lets an instance skip work.
When the left side of `<*>` is `none`, the result is `none` whatever the right side is, so `Option` never calls the function, and the right side is never computed.
~~~~

## Applicatives and monads

`<*>` may look familiar, because a `do` block can do the same job.
Every monad is an applicative, so `<*>` works for `Option`, `Except` and `IO`, and for them these two functions give the same results:

```lean
def addBoth (a b : Option Nat) : Option Nat := do
  let x ← a
  let y ← b
  return x + y

def addBoth' (a b : Option Nat) : Option Nat :=
  (· + ·) <$> a <*> b
```

So why have both?
The difference is in what a later part may know about an earlier one.

In a `do` block, a later step can use the result of an earlier step to decide what to do.
The step after `let x ← a` may look at `x`, and be a different step for every `x`.
With `<*>`, the parts cannot see each other: `a` and `b` are both fixed before either of them is looked at.

| Question                                          | `do` (monad) | `<*>` (applicative) |
| ------------------------------------------------- | ------------ | ------------------- |
| Can a later part depend on an earlier one?        | yes          | no                  |
| Can every part be examined, even after a failure? | no           | yes                 |

The second row follows from the first.
`Except` stops at the first error because it has to: the next step might need the value that is missing.
An applicative never has that problem, because no part needs another one.
So an applicative is free to look at every part, and to report all the errors at once, instead of the first one only.

This is what makes applicatives worth knowing.
A type that gathers every error can be an applicative, although it cannot be a monad.

## `mapA`

`List.mapA` brings `<*>` to a whole list.
It applies a function that returns a wrapped value to every element, and combines the results into one wrapped list.

```lean
def tenfold (n : Nat) : Option Nat :=
  if n > 0 then some (n * 10) else none

#eval [1, 2, 3].mapA tenfold -- some [10, 20, 30]
#eval [1, 0, 3].mapA tenfold -- none
```

With `Option`, one `none` makes the whole result `none`.
With `Noted`, every element adds its notes.

```lean
#eval ["x", "yy"].mapA (fun name => measured name name.length)
-- { notes := ["measured x", "measured yy"], value := [1, 2] }
```

## `<$>` is `pure` and `<*>`

Mapping a function is the same as wrapping it with `pure` and applying it with `<*>`.
This is how Lean builds the `Functor` instance of an applicative.

```lean
#eval area <$> width <*> height      -- some 12
#eval pure area <*> width <*> height -- some 12
```

## Keeping one side: `<*` and `*>`

`a <* b` and `a *> b` look at both sides, as `<*>` does, but keep the value of one side only: the one that the arrow points away from is dropped.
They are useful when one part is only there to be checked.

```lean
#eval some 1 <* some 2              -- some 1
#eval some 1 *> some 2              -- some 2
#eval some 1 <* (none : Option Nat) -- none
```

With `Noted`, both sides still add their notes.

```lean
#eval measured "width" 3 <* measured "height" 4
-- { notes := ["measured width", "measured height"], value := 3 }
```

## Why a type that gathers every error is not a monad

`bind` receives the first step and a function from its result to the next step.
When the first step has failed, there is no result to give to that function, so the next step cannot even be built, let alone examined for errors.
A `bind` can therefore only report the errors of the first failing step.

`seq` receives both parts ready-made, so it can look at both and join their errors.
If such a type had a `Monad` instance too, its `<*>` and its `do` blocks would disagree: one would report every error, and the other the first one only.
Users expect the two to agree, and so the type stays an applicative.

## The applicative laws

Lean does not check them, but code that works for any applicative expects these rules, among others:

1. `pure f <*> pure x` is the same as `pure (f x)`: wrapping adds nothing.
2. `pure (fun x => x) <*> v` is the same as `v`.
3. The wrappings are combined from left to right, and the grouping does not matter.

`Noted` keeps them because `pure` has no notes, and joining lists does not depend on how the joins are grouped.
