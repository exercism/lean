# Hints

## General

- The [Monads][monads] chapter of the Lean reference covers `Monad`, `pure` and `bind`.
- [The Monad Type Class][fpil] in *Functional Programming in Lean* introduces `Monad`, `pure` and `bind`.

## 1. Write `pure` and `bind`

- `f m.value` is the second logged value.
- `++` joins the two logs.

## 2. Make `Logged` a monad

- An instance of `Monad` defines `pure` and `bind`.

## 3. Log a step

- `()` is the only value of the type `Unit`.

## 4. Run the pre-flight check

- Write a `do` block: a line with `logStep …` adds a log line.
- `return` gives the final value.

[monads]: https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Monads/The-Monad-Type-Class/
