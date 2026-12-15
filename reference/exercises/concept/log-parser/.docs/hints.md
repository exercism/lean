# Hints

## General

- The [`String` API][string] in the Lean reference describes the functions on strings.
- Remember to `.copy` a slice back into a `String`.

## 1. Read the level

- `splitOn ":"` gives the part before the first colon as the first element.
- `trimAscii` removes the spaces, and `toUpper` changes the case.

## 2. Read the message

- After `splitOn ":"`, the message is all the parts after the first one.
- `intercalate` can put back the colons that `splitOn` removed.

## 3. Read the error code

- Split the message on spaces, and look at the last word.
- `List.getLast?` returns the last element of a list, if there is one.

## 4. Rewrite the line

- Reuse `level` and `message`.

## 5. Hide the numbers

- `String.map` applies a function to every character.

[string]: https://lean-lang.org/doc/reference/latest/Basic-Types/Strings/
