# Hints

## General

- [Varieties of Monads][except] in the Lean reference describes `Except`.
- [One API, Many Applications][fpil] in *Functional Programming in Lean* uses `Except` to report errors.

## 1. List the refusals

- Lean does not report a misspelled or misplaced type name in a signature as unknown: it quietly treats the name as a type parameter, and the errors then appear in other places.
- So the type has to be called exactly `WithdrawError`, and stand above the functions that use it.

## 2. Check the amount

- `0` is a multiple of `10`, so the order of the two checks decides which error it gets.

## 3. Draw on the account

- What `checkAmount` returns is an `Except`, and its content has to be taken out before it can be compared with a balance.

## 4. Hear the answer

- A pattern can look inside a result and name the error in one step.

## 5. Keep the balance on a refusal

- There is more than one way to leave `Except` behind: a `match`, or the conversion to `Option` from the introduction.

[except]: https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/Varieties-of-Monads/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Monads/One-API___-Many-Applications/
