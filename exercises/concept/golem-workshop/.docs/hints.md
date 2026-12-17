# Hints

## General

- [Lifting Monads][lifting] in the Lean reference explains how an action of an inner monad is used in an outer one.
- [A Monad Construction Kit][fpil] in *Functional Programming in Lean* builds `ExceptT` and `StateT` from scratch.

## 1. Take a part

- `get`, `set` and `modify` reach the stock through `ExceptT` without any help from you.
- A `throw` ends the computation, but the stock keeps every change that was made before it.

## 2. Build a golem

- Taking the same part several times is several steps, and each of them can fail.

## 3. Build all the golems

- `.run.run` peels the two layers in order: first `ExceptT`, then `StateM`, which is the one that needs the starting stock.
- The count of golems needs nothing new: a computation can return a number.

[lifting]: https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/Lifting-Monads/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Monad-Transformers/A-Monad-Construction-Kit/
