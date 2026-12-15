# Hints

## General

- The [Exceptions][exceptions] section of the Lean reference covers `throw`, `try`, `catch` and `finally`.

## 1. Check a code

- `throw (IO.userError "wrong code")` throws the error.

## 2. Open the vault

- `try … catch e => …` can return a different string in each case.

## 3. Try several codes

- Put the whole loop inside `try … finally`.
- Inside the loop, `try … catch` can count the wrong codes.
- `return true` leaves the action from inside the loop.

## 4. Validate a code

- `trimAscii` and `.copy` remove the spaces.
- `String.all` and `Char.isDigit` check the digits.

## 5. Use the keypad

- `IO.ofExcept` turns the result of `validateCode` into an action.

[exceptions]: https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/Varieties-of-Monads/#exception-monads
