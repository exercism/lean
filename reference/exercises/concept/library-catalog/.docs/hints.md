# Hints

## General

- The [Deriving Instances][deriving] chapter of the Lean reference lists the classes that can be derived.
- [Deriving Standard Classes][fpil] in *Functional Programming in Lean* covers `deriving`.

## 1. Make books comparable

- The introduction's table says which class provides each of the four abilities.
- The order of the fields already gives the right order for `compare`.

## 2. Show a book

- `instance : ToString Book where` is followed by the definition of `toString`.

## 3. Print the catalog

- `mergeSort` can use `compare`, if you check that the result is not `.gt`.
- `toString` uses your instance from task 2.

## 4. Spot the same book

- `String.toLower` converts a string to lower case.

## 5. Find the most common book

- A `HashMap Book Nat` can count the copies of each book.
- Sorting the books first makes ties easy: then you only replace the best book when another has strictly more copies.

[deriving]: https://lean-lang.org/doc/reference/latest/Type-Classes/Deriving-Instances/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Overloading-and-Type-Classes/Standard-Classes/#deriving-standard-classes
