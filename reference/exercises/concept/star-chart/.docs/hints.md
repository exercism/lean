# Hints

## General

- [Tuples][tuples] in the Lean reference covers pairs and longer tuples.
- [Prod][fpil] in *Functional Programming in Lean* introduces pairs.

## 1. Move a point

- `let (x, y) := point` gives names to both coordinates.

## 2. Measure the distance

- Name the two differences with `let` before squaring them.

## 3. Find the axis

- You can match on a position with tuple patterns such as `(0, _)`.
- The order of the patterns matters: the origin is on both axes.

## 4. Find the closer star

- `let (name, x, y) := star` takes a star apart.
- You can call `distanceSquared` with the star's position.

[tuples]: https://lean-lang.org/doc/reference/latest/Basic-Types/Tuples/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Polymorphism/#prod
