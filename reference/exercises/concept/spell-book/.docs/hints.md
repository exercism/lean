# Hints

## General

- The [Macros][macros] section of the Lean reference describes `macro`, `syntax` and `macro_rules`.

## 1. Double a spell

- `macro "twice!" s:term:max : term => …` declares the macro.

## 2. Chant several spells

- Write one rule for no spells, one for a single spell, and one for a spell followed by more spells.
- The last rule can use `chant[…]` again for the rest of the spells.

## 3. Repeat a spell

- `syntax "repeat!" num term:max : term` declares the shape.
- `n.getNat` reads the number, and `Lean.Syntax.mkNumLit (toString k)` builds a number literal for the next step.

## 4. Hold a spell back

- The expansion is an ordinary `if … then … else …`.

[macros]: https://lean-lang.org/doc/reference/latest/Notations-and-Macros/Macros/
