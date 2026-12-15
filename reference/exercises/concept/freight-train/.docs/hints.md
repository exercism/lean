# Hints

## General

- [Recursive Definitions][recursion] in the Lean reference explains how Lean checks recursive functions.
- [Datatypes and Patterns][fpil] in *Functional Programming in Lean* shows recursive functions on datatypes.
- Every function needs a case for the empty train, `[]`, and a case for a wagon in front of the rest of the train, `wagon :: rest`.

## 1. Count the wagons

- An empty train has no wagons.
- Otherwise, there is one wagon, plus the wagons in the rest of the train.

## 2. Weigh the train

- This is like counting, but with the weight of each wagon.

## 3. Check for dangerous cargo

- `||` combines the first wagon's answer with the answer for the rest of the train.

## 4. Find the heaviest wagon

- Match on the result of the recursive call: it is `none` when the rest of the train is empty.

## 5. Add wagons

- This time, the recursion is on the number of wagons: match on `0` and `n + 1`.

[recursion]: https://lean-lang.org/doc/reference/latest/Definitions/Recursive-Definitions/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Datatypes-and-Patterns/
