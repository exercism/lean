# Hints

## General

- [Pattern Matching][pattern-matching] in the Lean reference covers `match` in detail.
- [Datatypes and Patterns][fpil] in *Functional Programming in Lean* shows `match` on datatypes.

## 1. Name the snack

- Match on the code, and use `_` for all other codes.

## 2. Read the keypad

- Character literals are written with single quotes, such as `'A'`.
- Two patterns can share one result: `| 'A' | 'a' => …`.

## 3. Find the price

- You can match on the row and the member card at the same time: `match row, isMember with`.
- `_` can stand for either value in a pattern.

## 4. Report the change

- A function can be defined by patterns, without naming its parameter: the exercise file already gives the type `Nat → String`.
- Write the patterns in place of `:= sorry`, one per line, each starting with `|`.
- The pattern `n + 2` matches any number of at least `2`.

[pattern-matching]: https://lean-lang.org/doc/reference/latest/Terms/Pattern-Matching/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Datatypes-and-Patterns/
