# About

Some functions do not care about the type of the values that they work with.
Reversing a list works the same way for a list of numbers and for a list of strings.
Taking the first of two values works for any two values.

In a language without types on its functions, such as Python or JavaScript, you never notice: one function handles them all.
In Lean, every parameter has a type, so a function that takes a `List Nat` does not accept a `List String`.
Writing one copy of the function for each type is out of the question.

A **generic** function, also called polymorphic, is written once, for every type.
In place of a concrete type, it has a **type variable**: a name that stands for whatever type the caller uses.
Java and TypeScript write this as `<T>`.

## Reading generic types

Lean writes type variables with Greek letters, such as `α` (alpha) and `β` (beta).
In an editor with Lean support you can type `α` as `\a`, and `β` as `\b`.

You have been reading generic types for a while.
`List α` is a list of values of some type `α`, and `Option α` may hold a value of type `α`.
The type of `List.head?` is `List α → Option α`: for any type `α`, the function takes a list of `α`s and returns an optional `α`.

The same letter stands for the same type everywhere in one signature.
So this type promises that the option holds the type of the list's elements, and nothing else.

## Type parameters

A generic function takes the type as a parameter.

```lean
def firstOr (α : Type) (fallback : α) (xs : List α) : α :=
  match xs with
  | [] => fallback
  | x :: _ => x

#eval firstOr Nat 0 [5, 6]     -- 5
#eval firstOr String "none" [] -- "none"
```

`(α : Type)` says that `α` is a type, in the same way that `(n : Nat)` says that `n` is a number.
The caller passes `Nat` or `String` as the first argument, and the rest of the signature follows: with `Nat` for `α`, the fallback is a `Nat` and the list is a `List Nat`.

Passing the type every time is tedious, and Lean can usually work it out from the other arguments.
Curly braces make the parameter **implicit**: Lean fills it in for you.

```lean
def firstOrElse {α : Type} (fallback : α) (xs : List α) : α :=
  match xs with
  | [] => fallback
  | x :: _ => x

#eval firstOrElse 0 [5, 6]  -- 5
#eval firstOrElse "none" [] -- "none"
```

You can even leave the implicit parameter out.
When a signature uses a name like `α` that is not defined anywhere, Lean adds `{α : Type}` for you.

```lean
def twice (f : α → α) (x : α) : α :=
  f (f x)

#eval twice (· + 3) 10       -- 16
#eval twice (· ++ "!") "hey" -- "hey!!"
```

This is the form that you will write most of the time.

~~~~exercism/caution
Lean adds a type variable for any unknown name in a signature.
So a misspelled type name, such as `Strng`, becomes a type variable too, and the error that follows does not say that the name is unknown.
~~~~

## What a generic function cannot do

Inside `twice`, nothing is known about `α`.
The function cannot add two `α`s, compare them, or turn them into a string, because not every type can do those things.
It can only pass the values around: store them, return them, and hand them to the functions that it was given.

That limit is a strength.
A function of the type `List α → List α` cannot invent new elements or change the ones that it gets: it can only rearrange, drop or repeat them.
The type alone tells you a lot.

## Several type variables

A function can have more than one type variable.
Different letters may stand for different types, and may also stand for the same one.

```lean
def applyBoth (f : α → β) (pair : α × α) : β × β :=
  (f pair.1, f pair.2)

#eval applyBoth (· * 2) (3, 4)             -- (6, 8)
#eval applyBoth String.length ("a", "bcd") -- (1, 3)
```

## Generic types

Structures and inductive types can have type parameters too.

```lean
structure Pair (α β : Type) where
  first : α
  second : β
  deriving Repr

def swap (p : Pair α β) : Pair β α :=
  { first := p.second, second := p.first }

#eval swap { first := 1, second := "one" } -- { first := "one", second := 1 }
```

`Pair Nat String` is a pair of a number and a string.
`Pair` on its own is not a type: it needs its two parameters, as `List` needs one.

```lean
inductive Box (α : Type) where
  | empty
  | full (item : α)
  deriving Repr

def Box.unpack (box : Box α) (fallback : α) : α :=
  match box with
  | .empty => fallback
  | .full item => item

#eval (Box.full 7).unpack 0 -- 7
```

`List α` and `Option α` are defined in exactly this way: `Box` is `Option` under another name.

## Naming type variables

The Greek letter is only a habit: with `item` in place of `α`, as in `def twice (f : item → item) (x : item) : item`, the function is the same.

## The simplest generic functions

`id` returns its argument unchanged, and `Function.const` returns its first argument whatever the second one is.
Their types leave them no other choice.

```lean
#eval id 42                    -- 42
#eval Function.const Nat "a" 5 -- "a"
```

## Saying the type yourself

Sometimes Lean cannot work out an implicit parameter, because nothing in the call pins it down.
A type ascription on the result settles it, and so does a named argument.

```lean
#eval (firstOrElse 0 [] : Nat)    -- 0
#eval firstOrElse (α := Int) 0 [] -- 0
```

`@` before a function's name makes every implicit parameter explicit again.

```lean
#eval @firstOrElse String "none" [] -- "none"
```

## `Type` is the type of types

`Nat : Type` and `String : Type`, in the same way that `5 : Nat`.
`List` is not a type but a function from types to types, which Lean writes `List : Type → Type`.

```lean
#check Nat  -- Nat : Type
#check List -- List.{u} (α : Type u) : Type u
#check Pair -- Pair (α β : Type) : Type
```

The `u` in the second line is a universe level, a detail that this track does not need: read `Type u` as `Type`.
