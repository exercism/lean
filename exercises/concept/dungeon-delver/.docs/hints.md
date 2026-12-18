# Hints

## General

- [Optional Values][option] in the Lean reference lists the functions on `Option`.
- [Option][fpil] in *Functional Programming in Lean* introduces `Option`.

## 1. Find the treasure

- A value of type `Option Nat` is not a bare number: a found amount has to be wrapped.

## 2. Write the map note

- An `Option Nat` cannot go into a string as a number until you have taken it apart.

## 3. Count the gold

- A `match` works, and the introduction also has a function that swaps `none` for a default value.

## 4. Use a lucky charm

- A `match` works, and the introduction also has a shorter way to change a value that may be missing.

## 5. Open a door

- Both steps can fail, and the second needs the result of the first.
  Changing the room number inside the first `Option` would leave you with an `Option (Option Nat)`.

## 6. Search two rooms

- The second room matters only when the first search gives `none`: the introduction has an operator that means "or else".

[option]: https://lean-lang.org/doc/reference/latest/Basic-Types/Optional-Values/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Polymorphism/#Option
