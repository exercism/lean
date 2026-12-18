# Introduction

A structure groups several values together, like a tuple.
Unlike a tuple, each value has a name, called a field.

## Defining a structure

```lean
structure Book where
  title : String
  pages : Nat
  isRead : Bool
  deriving Repr, BEq
```

This defines a new type, `Book`, with three fields.
As with enumerations, `deriving Repr, BEq` lets the tests show values of the type, and lets you compare them with `==`.

## Creating values

There are several ways to create a value of a structure.

The clearest one names every field, between `{` and `}`.

```lean
def dune : Book := { title := "Dune", pages := 412, isRead := true }
```

Every structure also has a constructor called `mk`, which takes the fields in the order they were defined.

```lean
def hobbit : Book := Book.mk "The Hobbit" 310 false
```

When Lean knows which structure is expected, you can also use angle brackets, which you can type as `\<` and `\>` in an editor with Lean support.

```lean
def emma : Book := ⟨"Emma", 474, false⟩
```

## Reading fields

A field is read with a dot after the value.

```lean
#eval dune.title   -- "Dune"
#eval hobbit.pages -- 310
```

## Updating fields

Values in Lean never change.
Instead, `{ b with field := value }` creates a copy of `b` in which some fields have new values.

```lean
def markRead (b : Book) : Book :=
  { b with isRead := true }

#eval (markRead hobbit).isRead -- true
#eval hobbit.isRead            -- false
```

`hobbit` itself is unchanged: `markRead` returned a new book.

You can update several fields at once, separated by commas.

```lean
def secondEdition (b : Book) : Book :=
  { b with pages := b.pages + 20, isRead := false }

#eval (secondEdition dune).pages -- 432
```

## Default values

A field can have a default value.
When you create a value with `{ … }` and leave out that field, the default is used.

```lean
structure Settings where
  volume : Nat := 50
  muted : Bool := false
  deriving Repr, BEq

def quiet : Settings := { volume := 10 }

#eval quiet.muted -- false
#eval quiet       -- { volume := 10, muted := false }
```

## Taking a structure apart

Angle brackets also work in patterns, to give names to all the fields at once.

```lean
def summary (b : Book) : String :=
  let ⟨title, pages, _⟩ := b
  s!"{title}: {pages} pages"

#eval summary emma -- "Emma: 474 pages"
```
