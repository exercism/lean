# Hints

## General

- [Function Application][application] in the Lean reference covers `|>` and `<|`.
- `x |> f` means `f x`, and `(f ∘ g) x` means `f (g x)`.

## 1. Combine two stations

- In `f ∘ g`, `g` happens first.

## 2. Run the full line

- `|>` lets you write the stations in the order they happen.

## 3. Add a special station

- The result of `customLine` is a function, so `∘` is a good fit.

## 4. Inspect the parts

- `f <| x` means `f x`, so a check can be applied to the result of `fullLine` without parentheses around the call.

[application]: https://lean-lang.org/doc/reference/latest/Terms/Function-Application/
