# Hints

## General

- [Deriving Instances][deriving] in the Lean reference lists the classes that can be derived.
- [Deriving Standard Classes][fpil] in *Functional Programming in Lean* shows `deriving` at work.

## 1. Make scrolls comparable

- A derived `Ord` compares the fields in the order in which the structure lists them.
- `#eval` shows a single scroll even without `Repr`, but not a list of scrolls or an `Option Scroll`.

## 2. Show a scroll

- `ToString` is not among the classes that Lean can derive.

## 3. Write the catalog

- Deriving `Ord` gives you `compare`, but not `<` or `<=`, and sorting asks for a function that returns a `Bool`.

## 5. Find the most copied scroll

- A type can be the key of a hash map once it has both `BEq` and `Hashable`.
- The entries of a hash map come in no particular order, and the rule for ties needs one.

[deriving]: https://lean-lang.org/doc/reference/latest/Type-Classes/Deriving-Instances/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Overloading-and-Type-Classes/Standard-Classes/#deriving-standard-classes
