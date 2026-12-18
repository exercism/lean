# Hints

## General

- [Strings][strings] in the Lean reference lists the functions on `String`.
- [Characters, Strings, and Slices][fpil] in *Functional Programming in Lean* introduces `Char` and `String`.

## 1. Format the name

- The two names need different functions: one changes every letter, the other only the first.

## 2. Format the trade

- A condition can ask a question about a string, as it can about a number.

## 3. Build the pass line

- `++` joins strings only: a `Nat` has to become a string first, or go inside an interpolated string.
- Between the `{` and `}` of an interpolated string stands an expression, which may be a function call.

## 4. Check the length

- A line of exactly `30` characters still fits.

[strings]: https://lean-lang.org/doc/reference/latest/Basic-Types/Strings/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Characters___-Strings___-and-Slices/
