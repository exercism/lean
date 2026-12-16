# Hints

## General

- [Characters][chars] in the Lean reference lists the functions on `Char`.
- [Characters, Strings, and Slices][fpil] in *Functional Programming in Lean* introduces `Char` and `String`.

## 1. Find a letter's position

- A `Char` is not a number: Lean does no arithmetic on it until you convert it.
- An uppercase letter and its lowercase letter have different code points.

## 2. Find the letter at a position

- Position `26` has to land on `a` again: one of the operators on `Nat` wraps a number around like this.

## 3. Shift a letter

- Tasks 1 and 2 are the two halves of this one.

## 4. Encode any character

- `shiftLetter` always returns a lowercase letter.
- The introduction lists the functions that tell you what kind of character you have.

[chars]: https://lean-lang.org/doc/reference/latest/Basic-Types/Characters/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Characters___-Strings___-and-Slices/
