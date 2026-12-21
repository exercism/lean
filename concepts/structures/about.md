# About

A tuple groups values, but it tells them apart only by their position.
Is `("Dune", 412, 1965)` a title with its pages and its year, or the other way around?

A **structure** groups several values too, and gives each of them a name, called a **field**.
If you know the classes of Python or Java, or the objects of JavaScript, a structure is the data part of those: named fields, and nothing else.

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

The clearest way to create a value names every field, between `{` and `}`.

```lean
def dune : Book := { title := "Dune", pages := 412, isRead := true }
```

The fields can come in any order, and Lean reports an error when one is missing.

## Reading fields

A field is read with a dot after the value.

```lean
#eval dune.title -- "Dune"
#eval dune.pages -- 412
```

## Updating fields

Here is the main difference from the objects of other languages.
Values in Lean never change, so there is no `dune.pages = 500`.

Instead, `{ b with field := value }` creates a copy of `b` in which some fields have new values.

```lean
def markUnread (b : Book) : Book :=
  { b with isRead := false }

#eval (markUnread dune).isRead -- false
#eval dune.isRead              -- true
```

`dune` itself is unchanged: `markUnread` returned a new book.
A function that "changes" a structure always takes the old value and returns the new one.

You can update several fields at once, separated by commas.
The new values may use the old ones.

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

When every field has a default, `{}` creates the value that has all of them.

```lean
def standard : Settings := {}

#eval standard -- { volume := 50, muted := false }
```

## Other ways to create a value

Every structure has a constructor called `mk`, which takes the fields in the order in which they were defined.

```lean
def hobbit : Book := Book.mk "The Hobbit" 310 false
```

When Lean knows which structure is expected, you can also use angle brackets, which you can type as `\<` and `\>` in an editor with Lean support.

```lean
def emma : Book := ⟨"Emma", 474, false⟩
```

Both are shorter than `{ … }`, and both rely on the order of the fields, as a tuple does.

When a local name is the same as a field, `{ title, pages, isRead }` is short for `{ title := title, pages := pages, isRead := isRead }`.

```lean
def newBook (title : String) (pages : Nat) : Book :=
  let isRead := false
  { title, pages, isRead }

#eval (newBook "Ulysses" 730).pages -- 730
```

## Taking a structure apart

Angle brackets also work in patterns, to give names to all the fields at once.

```lean
def summary (b : Book) : String :=
  let ⟨title, pages, _⟩ := b
  s!"{title}: {pages} pages"

#eval summary emma -- "Emma: 474 pages"
```

A `match` can also name only the fields that it needs.

```lean
def isLong (b : Book) : Bool :=
  match b with
  | { pages := count, .. } => count > 400

#eval isLong dune -- true
```

## Structures inside structures

A field can hold another structure, and an update can reach into it.

```lean
structure Shelf where
  label : String
  favorite : Book
  deriving Repr, BEq

def shelf : Shelf := { label := "A", favorite := dune }

#eval shelf.favorite.title                                -- "Dune"
#eval { shelf with favorite.pages := 500 }.favorite.pages -- 500
```

## Fields are functions

`Book.title` is an ordinary function from a `Book` to a `String`, and `dune.title` is dot notation for `Book.title dune`.
So a field can be passed wherever a function is expected.
