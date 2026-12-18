# Hints

## General

- The [`do` notation][do] chapter of the Lean reference covers `let mut`, `for`, `while`, `break`, `continue` and `return`.
- [More do Features][fpil] in *Functional Programming in Lean* shows mutable variables, loops and early `return` at work.

## 1. Add up the first week

- A `for` loop over a list has no counter: when the number of rounds matters, a variable of your own has to count them.

## 2. Wait for the winch

- The parameters of a function cannot be reassigned: a value that changes in a loop needs its own `let mut`.

## 3. Find the first good day

- `return` inside a loop leaves the whole function, and not only the loop.

## 4. Plan the shifts

- A range written with `...` stops before its end, and a range written with `...=` includes it.
- `++` needs a list on both sides, also when one of them holds a single value.

[do]: https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/Syntax/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Monad-Transformers/More-do-Features/
