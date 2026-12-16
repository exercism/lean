# Hints

## General

- [Exception Monads][exceptions] in the Lean reference describes `throw` and `try`.
- An error in `IO` is a value of the type `IO.Error`, and not a `String`.

## 1. Check a code

- `throw` wants an `IO.Error`: the introduction shows how to make one from a message.

## 2. Open the vault

- A caught error turns into its message when it is interpolated into a string.

## 3. Try several codes

- `checkCode` reports a wrong code by throwing, so each try has to catch that error for the count to go on.
- What stands after `finally` runs on every way out: a `return`, an error, or the end of the loop.

## 5. Use the studs

- An `Except` value is not an `IO` action: the introduction has a section on getting from one to the other.

[exceptions]: https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/Varieties-of-Monads/#exception-monads
