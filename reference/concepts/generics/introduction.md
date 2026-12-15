# Introduction

Many functions do not care about the type of the values they work with.
Reversing a list works the same for a list of numbers and a list of strings.
Such functions are called generic, or polymorphic.

## Reading generic types

Lean writes generic types with Greek letters, such as `α` (alpha) and `β` (beta).
Each letter stands for any type.
For example, the type of `List.head?` is `List α → Option α`.

`List α → Option α` means: for any type `α`, the function takes a list of `α`s and returns an optional `α`.
In an editor with Lean support you can type `α` as `\a`, and `β` as `\b`.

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

Passing the type every time is tedious, and Lean can usually work it out from the other arguments.
Curly braces make the parameter implicit: Lean fills it in for you.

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
This applies to any unknown name, so a misspelled type name in a signature also becomes a type variable, instead of an error saying that the name is unknown.

```lean
def twice (f : α → α) (x : α) : α :=
  f (f x)

#eval twice (· + 3) 10       -- 16
#eval twice (· ++ "!") "hey" -- "hey!!"
```

The Greek letter is only a habit: with `item` in place of `α`, as in `def twice (f : item → item) (x : item) : item`, the function is the same.

The simplest generic function is `id`, which returns its argument unchanged.

```lean
#eval id 42 -- 42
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
`Pair` on its own is not a type: it needs its two parameters.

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

`List α` and `Option α` are defined in exactly this way.
