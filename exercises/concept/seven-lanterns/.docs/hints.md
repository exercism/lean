# Hints

## General

- [Finite Natural Numbers][fin] in the Lean reference describes `Fin` and its arithmetic.
- [Bounded Numbers][fpil] in *Functional Programming in Lean* explains how a `Fin` carries its proof.

## 1. Name a lantern

- A `Fin 7` indexes a `Vector` of seven values directly, and that lookup cannot fail: it needs no `?`, no `!` and no `Option`.

## 2. Walk to the next lantern

- Arithmetic on a `Fin 7` wraps around at `7` by itself.

## 3. Leave an offering

- A `Vector` keeps its length in its type, so only functions that cannot change the length give a `Vector` of seven back.

## 4. Read a lantern number

- A `Fin 7` is a number together with a proof that it is below `7`, and an `if` can give that proof a name.

[fin]: https://lean-lang.org/doc/reference/latest/Basic-Types/Finite-Natural-Numbers/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Programming___-Proving___-and-Performance/Bounded-Numbers/
