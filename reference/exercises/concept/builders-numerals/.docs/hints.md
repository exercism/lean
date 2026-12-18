# Hints

## General

- [Notations and Macros][notations] in the Lean reference describes `notation`, `infixl`, `infixr` and `prefix`.
- A notation is known only below its declaration, so each one has to stand above the first line that uses it.

## 1. Write glyphs

- In an editor with Lean support, `⟪` and `⟫` are typed as `\<<` and `\>>`.
- The strings of a notation are its fixed symbols, and they also decide how Lean prints a glyph back to you.

## 2. Combine glyphs

- The spaces inside the string of an operator are not part of the operator: they only say how it is printed.

## 3. Repeat glyphs

- `infixl` and `infixr` differ only in how a chain of the same operator is read.

## 4. Tidy up

- Carrying strokes into heels can leave ten heels or more, so the two carries depend on each other.

[notations]: https://lean-lang.org/doc/reference/latest/Notations-and-Macros/
