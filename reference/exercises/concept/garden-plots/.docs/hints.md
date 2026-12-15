# Hints

## General

- [Inductive Types][inductive] in the Lean reference covers constructors with data.
- [Datatypes and Patterns][fpil] in *Functional Programming in Lean* shows constructors with data and `match`.

## 1. Define the plots

- A constructor with data is written like `| rectangle (width length : Nat)`.
- End the definition with `deriving Repr, BEq`.

## 2. Calculate the area

- Match on the plot, with one pattern for each constructor.
- The area of an L-shape is the area of the outer square minus the area of the cut-out square.

## 3. Calculate the fence length

- The data of a constructor you don't need must be matched with `_`: a name you do not use is an error.

## 4. Resize a plot

- Each pattern can build a new plot with the same constructor.

## 5. Pick the larger plot

- You can call `area` on both plots.

[inductive]: https://lean-lang.org/doc/reference/latest/The-Type-System/Inductive-Types/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Datatypes-and-Patterns/
