# Hints

## General

- [Characters][chars] in the Lean reference lists the functions on `Char`.
- [Characters, Strings, and Slices][fpil] in *Functional Programming in Lean* introduces `Char` and `String`.

## 1. Find a letter's position

- Turn the letter into lowercase first.
- The code points of the lowercase letters are consecutive, starting at the code point of `'a'`.

## 2. Find the letter at a position

- `%` keeps a number within a range: `n % 26` is always between `0` and `25`.
- `Char.ofNat` turns a code point back into a character.

## 3. Shift a letter

- You can use `alphabetIndex` and `letterAt` together.

## 4. Encode any character

- `isUpper` and `isLower` tell you which kind of letter you have.
- `shiftLetter` always returns a lowercase letter, so you may need `toUpper`.

[chars]: https://lean-lang.org/doc/reference/latest/Basic-Types/Characters/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Characters___-Strings___-and-Slices/
