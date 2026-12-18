# Hints

## General

- [Linked Lists][lists] in the Lean reference lists the functions on `List`.
- [Linked Lists][fpil] in *Functional Programming in Lean* introduces `List`.

## 1. Add an item

- `contains` checks whether a value is in a list.
- `::` puts a value in front of a list.

## 2. Find the next item

- `head?` returns the first item as an `Option`.

## 3. Describe the list

- Match on the list with the patterns `[]`, `[x]`, `[x, y]` and `x :: rest`, in that order.

## 4. Fill the basket

- `take` and `drop` split a list at a position.

## 5. Read out an item

- `xs[i]?` returns the value at position `i` as an `Option`, counting from `0`.

[lists]: https://lean-lang.org/doc/reference/latest/Basic-Types/Linked-Lists/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Polymorphism/#linked-lists
