# Hints

## General

- The [`Except`][except] section of the Lean reference lists its functions.
- [One API, Many Applications][fpil] in *Functional Programming in Lean* shows how `Except` carries errors through a chain of steps.

## 1. List the errors

- An enumeration is an `inductive` type whose constructors take no arguments.

## 2. Check the amount

- `.error .notPositive` builds an error, and `.ok amount` a result.

## 3. Withdraw money

- `match` on the result of `checkAmount` before checking the balance.

## 4. Show the outcome

- Match on `.ok`, and on `.error` with each constructor of `WithdrawError`.

## 5. Keep the balance on failure

- `toOption` turns an `Except` into an `Option`.
- `Option.getD` provides a default value.

[except]: https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/Varieties-of-Monads/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Monads/One-API___-Many-Applications/
