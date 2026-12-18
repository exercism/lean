namespace CountingHouse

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
  | .ok balance => s!"Paid. Your balance is {balance}."
  | .error .notPositive => "Name an amount."
  | .error .notMultipleOfTen => "Name a multiple of 10."
  | .error .insufficientFunds => "Your account holds less than that."

def withdrawOrKeep (balance amount : Nat) : Nat :=
  (withdraw balance amount).toOption.getD balance

end CountingHouse
