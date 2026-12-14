# Hints

## General

- The [`Except`][except] section of the Lean reference lists its functions.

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
