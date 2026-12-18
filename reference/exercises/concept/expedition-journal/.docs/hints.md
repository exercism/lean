# Hints

## General

- [Functors, Monads and `do`-Notation][monads] in the Lean reference describes the `Monad` class.
- [The Monad Type Class][fpil] in *Functional Programming in Lean* builds several monads by hand.

## 1. Write `pure` and `bind`

- `bind` is the only place where two logs meet, so it alone decides their order.

## 2. Make `Logged` a monad

- A `Monad` instance needs only `pure` and `bind`: Lean fills in the other methods from these two.

## 3. Write a line

- `Unit` is the type with the single value `()`, for steps that are run only for what they add to the log.

## 4. Check the hoist

- Once `Logged` is a monad, `do`, `←` and `return` work for it as they do for `Option`, `Except` and `IO`.
- A step whose value is `()` can stand on a line of its own, without `let`.

[monads]: https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Monads/The-Monad-Type-Class/
