# Hints

## General

- `x |> f` means `f x`, and `(f ∘ g) x` means `f (g x)`.

## 1. Combine two stations

- In `f ∘ g`, `g` happens first.

## 2. Run the full line

- `|>` lets you write the stations in the order they happen.

## 3. Add a special station

- The result of `customLine` is a function, so `∘` is a good fit.

## 4. Inspect the parts

- `f <| x` means `f x`, so `(· % 3 == 0) <| fullLine part` checks the finished part without parentheses around `fullLine part`.
