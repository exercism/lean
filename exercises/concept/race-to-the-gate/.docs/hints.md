# Hints

## General

- [Basic Classes][ord] in the Lean reference describes `Ord`, `compare` and `Ordering`.
- [Equality and Ordering][fpil] in *Functional Programming in Lean* covers `Ord` and `compare`.

## 1. Compare two runners

- The second comparison only counts when the first one cannot decide: the introduction has a section on this.
- Strings are compared by character code, which is alphabetical order as long as the capitals match.

## 2. Find the three best times

- Asking for the first three values of a shorter list is not an error.

## 3. Rank the runners

- `mergeSort` wants a function that returns a `Bool`, and that says `true` for two equal values, while `compareRunners` returns an `Ordering`.

## 4. Find a runner's place

- Positions in a list count from `0`, and places from `1`.
- The `lists` concept showed a function that finds the position of a value, and it returns an `Option`.

[ord]: https://lean-lang.org/doc/reference/latest/Type-Classes/Basic-Classes/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Overloading-and-Type-Classes/Standard-Classes/#equality-and-ordering
