# Hints

## General

- [Strings][string] in the Lean reference describes every function on strings.
- [Characters, Strings, and Slices][fpil] in *Functional Programming in Lean* introduces `Char`, `String` and slices.
- Some string functions return a `String.Slice`, a view into the original text, which is not a `String` until it is copied.

## 2. Read the note

- Cutting an entry at its colons also cuts the note wherever it has colons of its own, and those have to come back.

## 3. Read the amount

- Reading a number from text may fail, and so may asking a list for its last value: two steps that each give an `Option`.
- The `option` concept showed how to chain two such steps without getting an `Option` inside an `Option`.

## 5. Hide the numbers

- A string can be changed character by character without being turned into a list first.

[string]: https://lean-lang.org/doc/reference/latest/Basic-Types/Strings/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Characters___-Strings___-and-Slices/
