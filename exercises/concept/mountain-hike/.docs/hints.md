# Hints

## General

- [Natural Numbers][nat] and [Integers][int] in the Lean reference cover `Nat` and `Int` in detail.
- [Types][fpil] in *Functional Programming in Lean* introduces the types you meet first.

## 2. Split total minutes back into hours and minutes

- Division on `Nat` gives a whole number: there are no fractions.

## 3. Calculate the water left in the canteen

- `Nat` subtraction stops at `0`, it never goes negative.

## 4. Calculate the elevation change

- Subtraction on `Int` can go below zero, unlike subtraction on `Nat`.
- A negative number needs parentheses when it is a function argument, for example `f 3 (-5)`.

[nat]: https://lean-lang.org/doc/reference/latest/Basic-Types/Natural-Numbers/
[int]: https://lean-lang.org/doc/reference/latest/Basic-Types/Integers/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Types/
