# Hints

## General

- [Structures and Constructors][structures] in the Lean reference covers creating and updating structures.
- [Structures][fpil] in *Functional Programming in Lean* shows how to define, create and update structures.

## 1. Define the character sheet

- A default value is written after the field's type: `level : Nat := 1`.
- End the definition with `deriving Repr, BEq`.

## 2. Create a new character

- When you leave out fields that have default values, the defaults are used.

## 3. Take damage

- `{ c with health := … }` creates an updated copy.
- Subtraction on `Nat` never goes below `0`.

## 4. Level up

- You can update two fields in the same `{ c with … }`.

## 5. Buy a potion

- Name the highest health with `let`.
- Use `if` to keep the healed health at or below the highest health.

[structures]: https://lean-lang.org/doc/reference/latest/Terms/Structures-and-Constructors/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Structures/
