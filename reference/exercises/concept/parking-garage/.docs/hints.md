# Hints

## General

- [Conditionals][conditionals] in the Lean reference covers `if` expressions.

## 1. Find long stays

- A comparison can be used as a `Bool`, so it can be the whole body of the function.

## 2. Find the hourly rate

- There are three cases, so you need an `if` with an `else if`.
- The conditions are checked from top to bottom.

## 3. Calculate the fee

- You can call `hourlyRate` from inside `fee`.
- An `if` expression has a value, so you can add it to another number.

## 4. Cap the fee

- You can call `fee` from inside `cappedFee`.
- Compare the fee with `20` to decide which value to return.

[conditionals]: https://lean-lang.org/doc/reference/latest/Terms/Conditionals/
