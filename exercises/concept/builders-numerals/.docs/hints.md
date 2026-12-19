# Hints

## General

- [Notations and Macros][notations] in the Lean reference describes `notation`, `infixl`, `infixr` and `prefix`.
- A notation is known only below its declaration, so each one has to stand above the first line that uses it.
- An operator can be declared for a function that is not implemented yet, as long as the function is declared above it.

## 1. Write glyphs and their operators

- In an editor with Lean support, `⟪` and `⟫` are typed as `\<<` and `\>>`.
- The spaces inside the string of an operator are not part of the operator: they only say how it is printed.

## 3. Repeat glyphs

- `infixl` and `infixr` differ only in how a chain of the same operator is read.

## 4. Tidy up

- Carrying strokes into heels can leave ten heels or more, so the two carries depend on each other.

[notations]: https://lean-lang.org/doc/reference/latest/Notations-and-Macros/
