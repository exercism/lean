# Hints

## General

- Each function can be written as `Id.run do`, followed by the steps.
- The [`do` notation][do] chapter of the Lean reference covers `let mut`, `for`, `while`, `break`, `continue` and `return`.

## 1. Find your longest streak

- Keep two mutable variables: the current streak and the best streak so far.

## 2. Count the weeks to your goal

- A `while` loop can grow the distance until it reaches the goal.
- Count the rounds of the loop.

## 3. Find your first long run

- Keep a mutable day counter, and `return` as soon as you find a long run.
- If the loop ends, there was no long run.

## 4. Plan your weeks

- Loop over the weeks with `1...=weeks`.
- `plan := plan ++ [distance]` adds a distance at the end of the plan.

[do]: https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/Syntax/
