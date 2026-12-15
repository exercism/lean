# Hints

## General

- The [`do` notation][do] chapter of the Lean reference covers `←`, `return`, `throw` and `try`.
- [`do`-Notation for Monads][fpil] in *Functional Programming in Lean* explains `do` and `←`.

## 1. Check the age

- `toNat?` returns an `Option`, so `match` on it, and `throw` when it is `none`.

## 2. Check the name

- `trimAscii` removes whitespace at both ends, and `.copy` turns the result back into a `String`.
- `String.all` checks every character.

## 3. Check the whole form

- Use `let name ← validateName name` and the same for the age.
- `String.contains` checks for a character.

## 4. Check many forms

- `List.mapM` does all the work, given the right function.
- `fun (name, age, email) => …` takes a triple apart.

[do]: https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/Syntax/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Monads/do--Notation-for-Monads/
