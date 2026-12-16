# Hints

## General

- [Functions][functions] in the Lean reference covers `fun` and the `·` shorthand.
- [Anonymous Functions][fpil] in *Functional Programming in Lean* shows `fun` and the `·` shorthand.

## 1. Add an ingredient twice

- A parameter whose type is `Nat → Nat` is called like any other function.

## 2. Make a booster

- `boost` takes one argument and returns a function, so its body is itself a function.

## 3. Brew with two ingredients

- The order matters: in the examples, swapping the two ingredients changes the result.

## 4. Stabilize a potion

- Partial application fills in parameters from the left, which is why the potency comes last.

[functions]: https://lean-lang.org/doc/reference/latest/Terms/Functions/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Additional-Conveniences/#anonymous-functions
