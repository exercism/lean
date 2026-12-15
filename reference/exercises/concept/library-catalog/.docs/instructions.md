# Instructions

You are helping the school library put its catalog on a computer.
Each book has a title, an author and a year of publication:

```lean
structure Book where
  title : String
  author : String
  year : Nat
```

The examples below use these books:

```lean
def dune : Book := { title := "Dune", author := "Frank Herbert", year := 1965 }
def newDune : Book := { title := "Dune", author := "Frank Herbert", year := 2021 }
def shoutyDune : Book := { title := "DUNE", author := "frank herbert", year := 2021 }
def emma : Book := { title := "Emma", author := "Jane Austen", year := 1815 }
```

## 1. Make books comparable

Add a `deriving` clause to `Book`, so that the tests can show books, and so that books can be compared with `==`, hashed, and compared with `compare`.
`#eval` shows a single book even without `Repr`, but not a list of books or an `Option Book`.
Books are ordered by title, then by author, then by year.

```lean
#eval compare dune emma -- Ordering.lt
#eval dune == newDune   -- false
```

## 2. Show a book

Define an instance of `ToString` for `Book`.
A book is shown as its title, `" by "`, its author, and its year between parentheses.

```lean
#eval toString dune -- "Dune by Frank Herbert (1965)"
#eval s!"New: {emma}" -- "New: Emma by Jane Austen (1815)"
```

## 3. Print the catalog

Define `catalog`, a function that takes a list of books.
It returns the books shown as in task 2, in the order of task 1.

```lean
#eval catalog [emma, dune] -- ["Dune by Frank Herbert (1965)", "Emma by Jane Austen (1815)"]
#eval catalog [] -- []
```

## 4. Spot the same book

The library often gets new editions of a book it already has, and the titles and names are not always written with the same capital letters.

Define `sameBook`, a function that takes two books.
It returns whether the books have the same title and the same author, ignoring upper and lower case.
The year does not matter.

```lean
#eval sameBook dune shoutyDune -- true
#eval sameBook dune emma       -- false
```

## 5. Find the most common book

Define `mostCopies`, a function that takes a list of books, which may contain several identical copies of a book (equal with `==`: same title, author and year).
It returns the book with the most copies in the list, or `none` if the list is empty.
When several books have the same, highest number of copies, it returns the first of them in the order of task 1.

```lean
#eval (mostCopies [emma, dune, emma]).map toString -- some "Emma by Jane Austen (1815)"
#eval mostCopies [] -- none
```
