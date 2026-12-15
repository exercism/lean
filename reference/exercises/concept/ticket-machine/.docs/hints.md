# Hints

## General

- The [Varieties of Monads][monads] section of the Lean reference covers `StateM`, `get`, `set` and `modify`.
- [One API, Many Applications][fpil] in *Functional Programming in Lean* builds state-passing code step by step.

## 1. Take a ticket

- `get` reads the next number, and `set` moves the machine on.
- `getModify` can do both at once.

## 2. Issue several tickets

- A `for` loop over `0...count` can run `nextTicket` again and again.
- `(← nextTicket)` uses its result in the middle of an expression.

## 3. Label the customers

- `mapM` runs a computation for each name.

## 4. Run a day

- `run` starts a computation with a given state.
- `Id.run` unwraps the result.

[monads]: https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/Varieties-of-Monads/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Monads/One-API___-Many-Applications/
