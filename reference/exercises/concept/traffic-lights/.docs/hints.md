# Hints

## General

- [Inductive Types][inductive] in the Lean reference covers `inductive`.
- [Datatypes and Patterns][fpil] in *Functional Programming in Lean* shows `inductive` types and `match`.

## 1. Define the colors

- List each constructor on its own line, after a `|`.
- End the definition with `deriving Repr, BEq`.

## 2. Change the light

- Match on the color, with one pattern for each constructor.

## 3. Decide who can go

- You can match on the color and the emergency flag at the same time.

## 4. Time each color

- Matching on two values lets you handle `yellow` with one pattern: `| .yellow, _ => …`.

## 5. Time a full cycle

- Call `duration` once for each color, and add the results.

[inductive]: https://lean-lang.org/doc/reference/latest/The-Type-System/Inductive-Types/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Datatypes-and-Patterns/
