# Instructions

You are writing the software of a cash machine.
The machine only has notes of `10`, and it must tell customers clearly why a withdrawal failed.

## 1. List the errors

Define an enumeration `WithdrawError` with three constructors:

- `notPositive`: the amount is `0`,
- `notMultipleOfTen`: the amount cannot be paid with notes of `10`,
- `insufficientFunds`: the account does not have enough money.

End the definition with `deriving Repr, BEq`.
Name the type exactly `WithdrawError`, and define it above the functions that use it: Lean does not report a misspelled or misplaced type name as unknown, but quietly treats it as a type variable, and the errors then appear in other places.

## 2. Check the amount

Define `checkAmount`, a function that takes an amount.
It returns the amount if it can be paid, or the error for the first problem in the order of task 1.

```lean
#eval checkAmount 50 -- Except.ok 50
#eval checkAmount 0  -- Except.error (CashMachine.WithdrawError.notPositive)
#eval checkAmount 45 -- Except.error (CashMachine.WithdrawError.notMultipleOfTen)
```

## 3. Withdraw money

Define `withdraw`, a function with two parameters:

1. the balance of the account,
2. the amount to withdraw.

It returns the new balance, or the error for the first problem in the order of task 1.

```lean
#eval withdraw 100 30  -- Except.ok 70
#eval withdraw 100 300 -- Except.error (CashMachine.WithdrawError.insufficientFunds)
```

## 4. Show the outcome

Define `describe`, a function that takes the result of a withdrawal.
It returns the message for the screen:

| Result                     | Message                              |
| -------------------------- | ------------------------------------ |
| a new balance              | `"Done. Your balance is <balance>."` |
| `notPositive`              | `"Please enter an amount."`          |
| `notMultipleOfTen`         | `"Please enter a multiple of 10."`   |
| `insufficientFunds`        | `"Not enough money."`                |

```lean
#eval describe (withdraw 100 30) -- "Done. Your balance is 70."
#eval describe (withdraw 100 45) -- "Please enter a multiple of 10."
```

## 5. Keep the balance on failure

Define `withdrawOrKeep`, a function with the same two parameters as `withdraw`.
It returns the new balance after a successful withdrawal, or the old balance if the withdrawal failed.

```lean
#eval withdrawOrKeep 100 30  -- 70
#eval withdrawOrKeep 100 300 -- 100
```
