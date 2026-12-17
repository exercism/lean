# Hints

## General

- [Linked Lists][lists] in the Lean reference describes every function on `List`.
- [Linked Lists][fpil] in *Functional Programming in Lean* shows how a list is built from `[]` and `::`.

## 1. Add a lead

- `::` takes a single value on its left and a list on its right, and not the other way round.

## 2. Take the next lead

- Asking a list for its first value can fail, so the answer is an `Option`, and you say what an empty list means.

## 3. Sum up the list

- A list literal used as a pattern fits lists of exactly that length, and a pattern with `::` fits every list that is long enough.
- Patterns are tried from top to bottom, so it matters which of the two comes first.

## 4. Send a party ahead

- Asking for more values than a list has is not an error: the functions that cut a list give what there is.

## 5. Read out a lead

- Positions in a list count from `0`, and Sefa counts from `1`.

[lists]: https://lean-lang.org/doc/reference/latest/Basic-Types/Linked-Lists/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Polymorphism/#linked-lists
