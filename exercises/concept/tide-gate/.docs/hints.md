# Hints

## General

- [Inductive Types][inductive] in the Lean reference covers `inductive`.
- [Datatypes and Patterns][fpil] in *Functional Programming in Lean* shows `inductive` types and `match`.
- Where Lean expects a `Lantern`, a constructor can be written with a leading dot, such as `.red`.

## 1. Define the colors

- The `deriving` clause belongs to the type, and comes after its last constructor.
- Lean does not report a misspelled or misplaced type name in a signature as unknown: it quietly treats the name as a type parameter, and the errors then appear in other places.
  So the type has to be called exactly `Lantern`, and stand above the functions that use it.

## 2. Change the lantern

- A `match` on an enumeration needs a case for every constructor: Lean names the ones you forget.

## 3. Decide who can pass

- When one case differs from all the others, `_` can stand for the others.

## 4. Time each color

- Matching on two values at once keeps a table like this one in a single `match`.

## 5. Time a full cycle

- `cycleTime` has no color among its parameters, but a constructor is a value you can write down anywhere.

[inductive]: https://lean-lang.org/doc/reference/latest/The-Type-System/Inductive-Types/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Datatypes-and-Patterns/
