# Hints

## General

- [Strings][strings] in the Lean reference lists the functions on `String`.
- [Characters, Strings, and Slices][fpil] in *Functional Programming in Lean* introduces `Char` and `String`.

## 1. Format the name

- `capitalize` and `toUpper` change the case of a string.
- `++` joins strings, and a space is the string `" "`.

## 2. Format the role

- `isEmpty` tells you whether a string has no characters.

## 3. Print the badge line

- String interpolation with `s!"…"` can put numbers and strings together.
- You can call `displayName` and `roleLabel` inside the `{ }` of an interpolated string.

## 4. Check the length

- `length` counts the characters of a string.

[strings]: https://lean-lang.org/doc/reference/latest/Basic-Types/Strings/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Characters___-Strings___-and-Slices/
