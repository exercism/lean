# Hints

## General

- [Pattern Matching][pattern-matching] in the Lean reference covers `match` in detail.

## 1. Name the snack

- Match on the code, and use `_` for all other codes.

## 2. Read the keypad

- Character literals are written with single quotes, such as `'A'`.
- Two patterns can share one result: `| 'A' | 'a' => …`.

## 3. Find the price

- You can match on the row and the member card at the same time: `match row, isMember with`.
- `_` can stand for either value in a pattern.

## 4. Report the change

- A function can be defined by patterns, without naming its parameter.
- The pattern `n + 2` matches any number of at least `2`.

[pattern-matching]: https://lean-lang.org/doc/reference/latest/Terms/Pattern-Matching/
