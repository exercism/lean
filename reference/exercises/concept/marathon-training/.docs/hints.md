# Hints

## General

- Each function can be written as `Id.run do`, followed by the steps.
- The [`do` notation][do] chapter of the Lean reference covers `let mut`, `for`, `while`, `break`, `continue` and `return`.
- [More do Features][fpil] in *Functional Programming in Lean* covers mutable variables, `for` loops and early `return`.

## 1. Add up your first week

- Keep two mutable variables: the total so far and the number of days counted.
- `break` leaves the loop once seven days are counted.

## 2. Count the weeks to your goal

- A `while` loop can grow the distance until it reaches the goal.
- Count the rounds of the loop.

## 3. Find your first long run

- Keep a mutable day counter, and `return` as soon as you find a long run.
- If the loop ends, there was no long run.

## 4. Plan your weeks

- Loop over the weeks with `1...=weeks`.
- Keep the plan in a mutable list, and add each week's distance at its end with `++` and a one-element list.

[do]: https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/Syntax/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Monad-Transformers/More-do-Features/
