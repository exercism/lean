# Hints

## General

- In an editor with Lean support, write `α` as `\a`. A plain name, such as `item`, works as a type parameter too.
- The [Function Types][functions] chapter of the Lean reference explains implicit parameters.
- [Implicit Arguments][fpil] in *Functional Programming in Lean* explains implicit arguments with examples.

## 1. Store an item

- `++` adds a list at the end of another.

## 2. Swap the contents of two lockers

- `{ a with items := … }` copies a locker and changes its items.

## 3. Change what is inside

- `List.map` does most of the work.

## 4. Take an item out

- The parameter has the type `Locker α`, and the result has the type `Option (α × Locker α)`.
- `match` on the items of the locker.

[functions]: https://lean-lang.org/doc/reference/latest/Terms/Function-Types/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Polymorphism/#implicit-parameters
