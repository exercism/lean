# Hints

## General

- [Varieties of Monads][monads] in the Lean reference describes the state monad.
- [One API, Many Applications][fpil] in *Functional Programming in Lean* builds a state monad step by step.

## 1. Stamp a tag

- The number that comes back is the one from before the stamp moved on.

## 2. Stamp several tags

- Loops and `let mut` work in a `do` block for `StateM`: a mutable variable and the state of the monad are two separate things.

## 3. Label the finds

- `map` with a function that returns a computation gives a list of computations, none of which has run: the introduction shows what to use for this.

## 4. Run a day

- Running a computation gives a pair, with the result first and the final state second.
- The introduction shows how to unwrap that pair for use in a pure function.

[monads]: https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/Varieties-of-Monads/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Monads/One-API___-Many-Applications/
