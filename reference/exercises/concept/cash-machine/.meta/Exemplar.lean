namespace CashMachine

inductive WithdrawError where
  | notPositive
  | notMultipleOfTen
  | insufficientFunds
  deriving Repr, BEq

def checkAmount (amount : Nat) : Except WithdrawError Nat :=
  if amount == 0 then .error .notPositive
  else if amount % 10 != 0 then .error .notMultipleOfTen
  else .ok amount

def withdraw (balance amount : Nat) : Except WithdrawError Nat :=
  match checkAmount amount with
  | .error e => .error e
  | .ok valid => if valid > balance then .error .insufficientFunds else .ok (balance - valid)

def describe (result : Except WithdrawError Nat) : String :=
  match result with
  | .ok balance => s!"Done. Your balance is {balance}."
  | .error .notPositive => "Please enter an amount."
  | .error .notMultipleOfTen => "Please enter a multiple of 10."
  | .error .insufficientFunds => "Not enough money."

def withdrawOrKeep (balance amount : Nat) : Nat :=
  (withdraw balance amount).toOption.getD balance

end CashMachine
