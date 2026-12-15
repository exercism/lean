namespace CashMachine

-- Define the `WithdrawError` type here.

/-- Returns `amount` if the machine can pay it, or the first problem with it. -/
def checkAmount (amount : Nat) : Except WithdrawError Nat :=
  sorry --remove this line and implement the function

/-- Returns the new balance, or the first problem with the withdrawal.
   Arguments:
   1. `balance`: the balance of the account
   2. `amount`: the amount to withdraw
-/
def withdraw (balance amount : Nat) : Except WithdrawError Nat :=
  sorry --remove this line and implement the function

/-- Returns the message for the screen after a withdrawal. -/
def describe (result : Except WithdrawError Nat) : String :=
  sorry --remove this line and implement the function

/-- Returns the new balance, or the old balance if the withdrawal failed.
   Arguments:
   1. `balance`: the balance of the account
   2. `amount`: the amount to withdraw
-/
def withdrawOrKeep (balance amount : Nat) : Nat :=
  sorry --remove this line and implement the function

end CashMachine
