# Hints

## General

- [Coercions][coercions] in the Lean reference describes when Lean inserts a coercion.
- [Coercions][fpil] in *Functional Programming in Lean* explains `Coe` and its relatives.

## 2. Update the balance

- Lean turns a `Nat` into an `Int` where an `Int` is expected, but a subtraction between two `Nat`s has already stopped at `0` by then.

## 3. Check a purchase

- A coercion is inserted only where Lean expects the other type, and a field access gives it no such place.
- A type ascription, as in the examples of task 1, is one way to say which type you expect.

## 4. Work out the debt

- From `Int` to `Nat` there is no coercion, because the sign would be lost: the introduction shows two functions for it, which treat negative numbers differently.

[coercions]: https://lean-lang.org/doc/reference/latest/Coercions/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Overloading-and-Type-Classes/Coercions/
