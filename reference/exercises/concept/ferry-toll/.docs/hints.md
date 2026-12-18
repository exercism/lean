# Hints

## General

- [Conditionals][conditionals] in the Lean reference covers `if` expressions.

## 1. Find long crossings

- A comparison can stand wherever a `Bool` is expected, without an `if` around it.

## 2. Find the hourly rate

- Conditions are checked from top to bottom, and the first one that holds decides the result.

## 3. Calculate the toll

- An `if` is an expression with a value, not a statement, so it can be part of a larger expression when it is in parentheses.

## 4. Cap the toll

- Every `if` needs an `else`, and both branches must have the same type.

[conditionals]: https://lean-lang.org/doc/reference/latest/Terms/Conditionals/
