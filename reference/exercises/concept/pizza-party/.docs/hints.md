# Hints

## General

- [Definitions][definitions] in the Lean reference covers `let` and `where`.
- [Local Definitions][fpil] in *Functional Programming in Lean* shows `let` inside a definition.

## 1. Order enough pizza

- Use `let` to name the total number of slices.
- Dividing `n + 7` by `8` rounds `n / 8` up to a whole number.

## 2. Count the leftovers

- You can call `pizzasToOrder` and name its result with `let`.

## 3. Calculate the cost

- A `where` helper can find the price of one pizza from the number of pizzas.

## 4. Share the cost

- This is another division that rounds up.

[definitions]: https://lean-lang.org/doc/reference/latest/Definitions/Definitions/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Additional-Conveniences/#local-definitions
