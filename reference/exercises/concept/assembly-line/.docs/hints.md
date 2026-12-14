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

- The last step of a pipeline can be an anonymous function that returns a `Bool`.
