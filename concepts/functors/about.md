# About

You have already changed the values in a list with `List.map`, and the value in an option with `Option.map`.

```lean
#eval [1, 2, 3].map (· + 1) -- [2, 3, 4]
#eval (some 3).map (· + 1)  -- some 4
```

These are two functions on two different types, but they do the same job.
Each one reaches inside a container, applies a function to what it finds there, and leaves the container itself alone.
The list still has three elements, and the option is still a `some`.

A type that can do this is called a **functor**.
The word comes from mathematics and sounds harder than the idea is: a functor is anything that you can map over.
This concept is about seeing that one idea behind many types, and about the type class that gives it a name.

## One operator for every container

Lean has a single operator for "apply this function to the values inside": `<$>`.
The function goes on the left, and the container on the right.

```lean
#eval (· + 1) <$> [1, 2, 3]           -- [2, 3, 4]
#eval (· + 1) <$> some 3              -- some 4
#eval (· + 1) <$> (none : Option Nat) -- none
```

It helps to read `f <$> x` as "`f`, applied inside `x`".
The same line of code works for a list and for an option, because `<$>` belongs to a type class, `Functor`, and both types have an instance of it.
The method behind the operator is called `map`.

## Shape and contents

A good way to think about a functor is to split a value into two parts: its **shape** and its **contents**.

| Value                 | Shape                        | Contents      |
| --------------------- | ---------------------------- | ------------- |
| `[1, 2, 3]`           | a list with three places     | `1`, `2`, `3` |
| `some 3`              | an option that holds a value | `3`           |
| `(none : Option Nat)` | an option that holds nothing | nothing       |

Mapping never changes the shape.
It only replaces each of the contents with the result of the function.
This is why mapping over `none` gives `none`: there is nothing inside to change, and the shape stays as it was.

The contents may get a new type, though, because the function decides what comes out.

```lean
#eval String.length <$> some "oak" -- some 3
#eval (· % 2 == 0) <$> [1, 2, 3]   -- [false, true, false]
```

The first line turns an `Option String` into an `Option Nat`.
It is still an option, and it is still a `some`.

## The `Functor` class

So far, a type class has described types such as `Nat` or `String`.
`Functor` is different: it describes containers such as `List` and `Option`, before they are told what they hold.

`List` on its own is not a type.
No value has the type `List`: a value is a `List Nat`, or a `List String`.
`List` is more like a function on types: give it `Nat`, and it gives back the type `List Nat`.
Lean writes that as `List : Type → Type`.

The class says exactly this:

```lean
class Functor (f : Type → Type) where
  map : (α → β) → f α → f β
```

Read it one piece at a time:

- `f : Type → Type` is the container without its contents, such as `List` or `Option`.
- `α → β` is the function that changes one value.
- `f α` is the container that you start with, such as `List Nat`.
- `f β` is the container that you get, such as `List String`.

So `map` turns a function on single values into a function on whole containers.

## Writing an instance

Your own generic types can be functors too.
Here is a value with a label attached to it:

```lean
structure Labeled (α : Type) where
  label : String
  value : α
  deriving Repr
```

To make it a functor, say what `map` does.
There is one value of type `α` inside, so the function is applied to that one, and the label is copied as it is.
The instance names `Labeled` without its parameter, because the class asks for the container alone.

```lean
instance : Functor Labeled where
  map f x := { label := x.label, value := f x.value }

#eval (· * 2) <$> ({ label := "width", value := 21 } : Labeled Nat)
-- { label := "width", value := 42 }
```

An inductive type works in the same way, with one case for each constructor.
In each case, ask the same question: where are the values of type `α`?
Apply the function to those, and rebuild the same constructor around the results.

```lean
inductive Guess (α : Type) where
  | sure (value : α)
  | unsure (value : α)
  | noIdea
  deriving Repr

instance : Functor Guess where
  map f
    | .sure value => .sure (f value)
    | .unsure value => .unsure (f value)
    | .noIdea => .noIdea

#eval toString <$> Guess.unsure 7 -- Guess.unsure "7"
```

`noIdea` holds no value, so there is nothing to apply the function to, as with `none`.

## What `map` must keep

Lean accepts any `map` that has the right type, but not every such function is a sensible one.
A `map` for `Guess` could turn every `sure` into an `unsure`, and one for `Labeled` could erase the label.
Both would compile, and both would surprise everybody who uses them, because they change the shape.

~~~~exercism/note
Lean does not check that a `map` leaves the shape alone.
It is a promise that you make to the people who use your type.
A `map` that only applies the function to the values of type `α`, and copies everything else, always keeps it.
~~~~

## Functions for any functor

The reward for having a class is that a function can ask for "some functor", without saying which one.
The constraint `[Functor f]` means: this works for every container `f` that has a `Functor` instance.

```lean
def describe [Functor f] (numbers : f Nat) : f String :=
  (fun n => s!"number {n}") <$> numbers

#eval describe [1, 2]         -- ["number 1", "number 2"]
#eval describe (some 3)       -- some "number 3"
#eval describe (Guess.sure 4) -- Guess.sure "number 4"
```

`describe` was written once, and it works for lists, for options, and for a type that did not exist when the library was written.

## Functors inside functors

Containers are often nested: a list of options, or an option that holds a list.
One `<$>` reaches one level deep, so two levels need two of them.

Take a list of options, where every number should grow by one.
The outer `<$>` visits each element of the list, and each element is an option.
So the function that it applies must itself map over an option.

```lean
def addOne (reading : Option Nat) : Option Nat :=
  (· + 1) <$> reading

#eval addOne <$> [some 1, none, some 3] -- [some 2, none, some 4]
```

The helper can also be written in place, as an anonymous function.

```lean
#eval ((· + 1) <$> ·) <$> [some 1, none, some 3] -- [some 2, none, some 4]
```

Both shapes survive: the list still has three elements, and the `none` is still a `none`.

## The same operator, turned around

`<&>` is the same operator the other way around, with the container first.
It reads well when the container is a long expression and the function is short.

```lean
#eval [1, 2, 3] <&> (· * 10) -- [10, 20, 30]
```

## The functor laws

Two rules say what "leaves the shape alone" means:

1. Mapping the function that returns its argument unchanged changes nothing: `(fun x => x) <$> box` is `box`.
2. Mapping twice is the same as mapping once with both functions, one after the other: `g <$> (f <$> box)` is `(fun x => g (f x)) <$> box`.

A `map` that erases the label breaks the first rule: nothing should change, and yet the label is gone.

These are called the **functor laws**.
Code that is written for any functor relies on them: it may merge two maps into one, or drop a map of the identity, and expect the same result.

```lean
#eval (fun x => x) <$> [1, 2, 3]           -- [1, 2, 3]
#eval (· * 2) <$> ((· + 1) <$> [1, 2, 3])  -- [4, 6, 8]
#eval (fun x => (x + 1) * 2) <$> [1, 2, 3] -- [4, 6, 8]
```

## Functors that are not containers

"Container" is a helpful picture, but the class asks for less: a type with one parameter, and a `map` that keeps the two laws.
Some functors hold their value in a looser sense.

`Except ε` is a functor: `<$>` changes the value of an `ok`, and passes an `error` through.
`IO` is a functor as well: `f <$> action` is the action that runs `action` and applies `f` to its result.
No value is "inside" an action before it runs, and still the shape, here the effects that the action performs, stays the same.

```lean
#eval (· + 1) <$> (Except.ok 3 : Except String Nat)         -- Except.ok 4
#eval (· + 1) <$> (Except.error "lost" : Except String Nat) -- Except.error "lost"
```

## Types that cannot be functors

`map` must accept any function, to any type.
A hash set fails this test: it can only hold types that have `BEq` and `Hashable`, and mapping could merge two elements into one, which changes the shape.
Such types have their own `map`-like functions, with the extra constraints, but no `Functor` instance.

## Replacing every value

`Functor.mapConst` replaces every value by the same one, and keeps the shape.

```lean
#eval Functor.mapConst 0 [1, 2, 3]  -- [0, 0, 0]
#eval Functor.mapConst "?" (some 3) -- some "?"
```
