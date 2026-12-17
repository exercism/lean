# Hints

## General

- [Function Application][application] in the Lean reference covers `|>` and `<|`.

## 1. Combine two steps

- Composition reads from right to left: in `f ∘ g`, `g` is applied first.

## 2. Run the full bench

- A pipeline reads from left to right, the opposite of composition.

## 3. Add a special step

- `customBench` returns a function, so there is no value to start a pipeline from.

## 4. Test the lens

- Everything to the right of `<|` is evaluated first, as a single argument.

[application]: https://lean-lang.org/doc/reference/latest/Terms/Function-Application/
