# Hints

## General

- The [Notations and Macros][notations] chapter of the Lean reference covers `infixl`, `prefix` and `notation`.
- Type `⟪` as `\<<`, `⟫` as `\>>`, `⊞` as `\boxplus`, `⊠` as `\boxtimes`, and `♮` as `\natural`.

## 1. Write glyphs

- `notation` declares a pattern of symbols and arguments, as in the introduction.
- The pattern stands for a call to `Glyph.mk`.

## 2. Combine glyphs

- `infixl` declares an operator between two arguments, as in the introduction.
- The precedence of `+` is `65`.

## 3. Repeat glyphs

- `infixr` declares an operator that groups to the right, as in the introduction.
- The precedence of `*` is `70`.

## 4. Tidy up

- Work out the number the glyph stands for, then split it into hundreds, tens and ones again.
- `prefix` declares an operator written before its argument, as in the introduction; `max` is the highest precedence.

[notations]: https://lean-lang.org/doc/reference/latest/Notations-and-Macros/
