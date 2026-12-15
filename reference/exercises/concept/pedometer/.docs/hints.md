# Hints

## General

- [Recursive Definitions][recursion] in the Lean reference explains how Lean handles recursive functions.
- [Tail Recursion][fpil] in *Functional Programming in Lean* explains accumulators and tail recursion.
- Define a helper `go` with `where`, and call it with the starting values of the accumulators.

## 1. Count all steps

- The accumulator starts at `0`, and each day adds its steps to it.

## 2. Find the best day

- The accumulator is the best day so far.

## 3. Reach a goal

- You need two accumulators: the total so far, and the number of days so far.
- You can stop as soon as the total reaches the goal.

## 4. Find the longest streak

- You need two accumulators: the current streak, and the longest streak so far.
- A day below the goal sets the current streak back to `0`.

[recursion]: https://lean-lang.org/doc/reference/latest/Definitions/Recursive-Definitions/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Programming___-Proving___-and-Performance/Tail-Recursion/
