# Hints

## General

- [Functions][functions] in the Lean reference covers `fun` and the `·` shorthand.
- [Anonymous Functions][fpil] in *Functional Programming in Lean* shows `fun` and the `·` shorthand.

## 1. Add an ingredient twice

- Apply the effect to the potency, and then apply it again to the result.

## 2. Make a booster

- The return type of `boost` is a function type, `Nat → Nat`.
- You can return an anonymous function made with `fun`.

## 3. Brew with two ingredients

- The second effect is applied to the result of the first one.

## 4. Stabilize a potion

- Name the new potency with `let`, then compare it with the limit.

[functions]: https://lean-lang.org/doc/reference/latest/Terms/Functions/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Additional-Conveniences/#anonymous-functions
