# Hints

## General

- The [`Ord` class][ord] in the Lean reference describes `compare` and `Ordering`.
- [Equality and Ordering][fpil] in *Functional Programming in Lean* covers `Ord` and `compare`.

## 1. Compare two runners

- Compare the times first, then break ties with `Ordering.then`.

## 2. Find the podium times

- Sort the times, then `take` the first three.

## 3. Rank the runners

- `mergeSort` can use `compareRunners`, if you check that the result is not `.gt`.
- `map` turns the sorted runners into names.

## 4. Find a runner's place

- `List.idxOf?` returns the position of a value in a list, starting from `0`.

[ord]: https://lean-lang.org/doc/reference/latest/Type-Classes/Basic-Classes/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Overloading-and-Type-Classes/Standard-Classes/#equality-and-ordering
