# Hints

## General

- [Pattern Matching][pattern-matching] in the Lean reference covers `match` in detail.
- [Datatypes and Patterns][fpil] in *Functional Programming in Lean* shows `match` on datatypes.

## 1. Name the ware

- A `match` has to cover every possible value, and a `Nat` has more values than you can list.

## 2. Read the levers

- A `Char` is written with single quotes: double quotes make a `String`, which is a different type.
- Two patterns that give the same result do not need two lines.

## 3. Find the price

- A `match` can look at two values at once.
- Patterns are tried from top to bottom, so a general pattern has to come after the specific ones.

## 4. Report the change

- The stub gives `changeMessage` a function type and no parameter name: the introduction shows how to define such a function by patterns alone.
- In a pattern like `n + 1`, the name stands for the smaller number, not for the number that was matched.

[pattern-matching]: https://lean-lang.org/doc/reference/latest/Terms/Pattern-Matching/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Datatypes-and-Patterns/
