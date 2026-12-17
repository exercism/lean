# Instructions

A side door of the archive opens on a hall of stone counters: the counting house of the Builders.
Behind the middle counter sits a stone teller that still keeps the accounts and still speaks, and one of its accounts is in the name of Ilva Quill's apprentice.
The teller pays out only in tokens of `10`, and it says exactly why whenever it refuses.

## 1. List the refusals

Define an enumeration `WithdrawError` with three constructors:

- `notPositive`: the amount is `0`,
- `notMultipleOfTen`: the amount cannot be paid in tokens of `10`,
- `insufficientFunds`: the account holds less than the amount.

End the definition with `deriving Repr, BEq`.

## 2. Check the amount

Define `checkAmount`, a function that takes an amount.
It returns the amount if it can be paid, or the error for the first problem in the order of task 1.

```lean
#eval checkAmount 50 -- Except.ok 50
#eval checkAmount 0  -- Except.error (CountingHouse.WithdrawError.notPositive)
#eval checkAmount 45 -- Except.error (CountingHouse.WithdrawError.notMultipleOfTen)
```

## 3. Draw on the account

Define `withdraw`, a function with two parameters:

1. the balance of the account,
2. the amount to withdraw.

It returns the new balance, or the error for the first problem in the order of task 1.

```lean
#eval withdraw 100 30  -- Except.ok 70
#eval withdraw 100 300 -- Except.error (CountingHouse.WithdrawError.insufficientFunds)
```

## 4. Hear the answer

Define `describe`, a function that takes the result of a withdrawal.
It returns what the teller says:

| Result              | The teller says                        |
| ------------------- | -------------------------------------- |
| a new balance       | `"Paid. Your balance is <balance>."`   |
| `notPositive`       | `"Name an amount."`                    |
| `notMultipleOfTen`  | `"Name a multiple of 10."`             |
| `insufficientFunds` | `"Your account holds less than that."` |

```lean
#eval describe (withdraw 100 30) -- "Paid. Your balance is 70."
#eval describe (withdraw 100 45) -- "Name a multiple of 10."
```

## 5. Keep the balance on a refusal

Define `withdrawOrKeep`, a function with the same two parameters as `withdraw`.
It returns the new balance after a successful withdrawal, or the old balance if the teller refused.

```lean
#eval withdrawOrKeep 100 30  -- 70
#eval withdrawOrKeep 100 300 -- 100
```
