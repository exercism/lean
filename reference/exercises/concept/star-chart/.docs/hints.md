# Hints

## General

- [Tuples][tuples] in the Lean reference covers pairs and longer tuples.
- [Prod][fpil] in *Functional Programming in Lean* introduces pairs.

## 1. Move a point

- The introduction shows more than one way to take a pair apart: all of them work here.

## 2. Measure the distance

- A difference of two `Int`s can be negative, and its square is positive all the same.

## 3. Find the axis

- The origin lies on both axes, so the order of your patterns decides what it is called.

## 4. Find the closer star

- `String × Int × Int` is a pair whose second part is itself a pair, so a star's position is already one value.

[tuples]: https://lean-lang.org/doc/reference/latest/Basic-Types/Tuples/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Polymorphism/#prod
