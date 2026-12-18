# Hints

## General

- [Recursive Definitions][recursion] in the Lean reference explains how Lean checks a recursive function.
- [Datatypes and Patterns][fpil] in *Functional Programming in Lean* walks through recursive functions step by step.

## 1. Count the carts

- Lean reports a name in a pattern that is never used: `_` stands for a value that you do not need.

## 3. Look for blasting powder

- To choose the answer for an empty train, ask which answer leaves the result for a longer train right.

## 4. Find the heaviest cart

- The recursive call gives an `Option`, which has to be taken apart before its content can be compared with a weight.

## 5. Couple more carts

- Recursion does not have to follow the list: here the train never gets shorter, and something else gets smaller.

[recursion]: https://lean-lang.org/doc/reference/latest/Definitions/Recursive-Definitions/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Datatypes-and-Patterns/
