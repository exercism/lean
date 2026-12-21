# Introduction

`List.map` applies a function to every element of a list.
`Option.map` applies a function to the value in an option, if there is one.
Both do the same thing: they change the values inside, and leave everything around them as it is.
A type that can do this is called a functor, and Lean has a type class for it.

## `<$>`

The method of the `Functor` class is `map`, and `<$>` is its operator: `f <$> x` applies `f` to the values inside `x`.

```lean
#eval (· + 1) <$> [1, 2, 3]           -- [2, 3, 4]
#eval (· + 1) <$> some 3              -- some 4
#eval (· + 1) <$> (none : Option Nat) -- none
#eval String.length <$> some "oak"    -- some 3
```

The result has the same shape as before: a list of the same length, a `some` or a `none` as before.
Only the values change, and their type may change with them.

`x <&> f` is the same with the function last, which reads well after a long expression.

```lean
#eval [1, 2, 3] <&> (· * 10) -- [10, 20, 30]
```

## The `Functor` class

`Functor` is not a class of types such as `List Nat`.
It is a class of things like `List` and `Option`, which still need a type to become a type.

```lean
class Functor (f : Type → Type) where
  map : (α → β) → f α → f β
```

`f : Type → Type` says that `f` takes a type and gives a type: `List` takes `Nat` and gives `List Nat`.
`map` turns a function from `α` to `β` into a function from `f α` to `f β`.

## Writing an instance

Your own generic types can be functors.
The instance names the type without its parameter.

```lean
structure Labeled (α : Type) where
  label : String
  value : α
  deriving Repr

instance : Functor Labeled where
  map f x := { label := x.label, value := f x.value }

#eval (· * 2) <$> ({ label := "width", value := 21 } : Labeled Nat)
-- { label := "width", value := 42 }
```

For an inductive type, `map` has a case for each constructor.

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

## What `map` must keep

`map` only applies the function.
It does not drop a value, repeat one, reorder them, or touch anything else, such as the label above.
Two rules say this exactly:

- mapping the function that returns its argument unchanged changes nothing,
- mapping one function and then another is the same as mapping once with both functions, one after the other.

Lean does not check these rules, but everyone who uses your instance relies on them.

## Functions for any functor

A function can ask for a `Functor` instance instead of naming one type.
It then works for lists, options, and your own functors alike.

```lean
def describe [Functor f] (numbers : f Nat) : f String :=
  (fun n => s!"number {n}") <$> numbers

#eval describe [1, 2]         -- ["number 1", "number 2"]
#eval describe (some 3)       -- some "number 3"
#eval describe (Guess.sure 4) -- Guess.sure "number 4"
```

## Functors inside functors

To change the values of a list of options, map over the list with a function that maps over an option.

```lean
#eval ((· + 1) <$> ·) <$> [some 1, none, some 3] -- [some 2, none, some 4]
```
