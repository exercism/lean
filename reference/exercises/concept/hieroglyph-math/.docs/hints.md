# Hints

## General

- The [Notations and Macros][notations] chapter of the Lean reference covers `infixl`, `prefix` and `notation`.
- Type `⟪` as `\<<`, `⟫` as `\>>`, `⊞` as `\boxplus`, `⊠` as `\boxtimes`, and `♮` as `\natural`.

## 1. Write glyphs

- `notation "⟪" c ", " h ", " s "⟫" => …` declares the pattern.
- `Glyph.mk c h s` builds the glyph.

## 2. Combine glyphs

- `infixl:65 " ⊞ " => merge` declares the operator.

## 3. Repeat glyphs

- The precedence of `*` is `70`.

## 4. Tidy up

- Work out the number the glyph stands for, then split it into hundreds, tens and ones again.
- `prefix:max "♮" => normalize` declares the operator.

[notations]: https://lean-lang.org/doc/reference/latest/Notations-and-Macros/
