import LeanTest
import CashMachine

open LeanTest

instance [BEq ε] [BEq α] : BEq (Except ε α) where
  beq
    | .ok a, .ok b => a == b
    | .error a, .error b => a == b
    | _, _ => false

def cashMachineTests : TestSuite :=
  (TestSuite.empty "CashMachine")
  |>.addTest "the three errors" (do
      return assertEqual ([CashMachine.WithdrawError.notPositive, CashMachine.WithdrawError.notMultipleOfTen, CashMachine.WithdrawError.insufficientFunds]) ([CashMachine.WithdrawError.notPositive, CashMachine.WithdrawError.notMultipleOfTen, CashMachine.WithdrawError.insufficientFunds])) (taskId := some 1)
  |>.addTest "a valid amount" (do
      return assertEqual ((Except.ok 50 : Except CashMachine.WithdrawError Nat)) (CashMachine.checkAmount 50)) (taskId := some 2)
  |>.addTest "zero" (do
      return assertEqual ((Except.error .notPositive : Except CashMachine.WithdrawError Nat)) (CashMachine.checkAmount 0)) (taskId := some 2)
  |>.addTest "not a multiple of ten" (do
      return assertEqual ((Except.error .notMultipleOfTen : Except CashMachine.WithdrawError Nat)) (CashMachine.checkAmount 45)) (taskId := some 2)
  |>.addTest "the smallest amount" (do
      return assertEqual ((Except.ok 10 : Except CashMachine.WithdrawError Nat)) (CashMachine.checkAmount 10)) (taskId := some 2)
  |>.addTest "a valid withdrawal" (do
      return assertEqual ((Except.ok 70 : Except CashMachine.WithdrawError Nat)) (CashMachine.withdraw 100 30)) (taskId := some 3)
  |>.addTest "not enough money" (do
      return assertEqual ((Except.error .insufficientFunds : Except CashMachine.WithdrawError Nat)) (CashMachine.withdraw 100 300)) (taskId := some 3)
  |>.addTest "the whole balance" (do
      return assertEqual ((Except.ok 0 : Except CashMachine.WithdrawError Nat)) (CashMachine.withdraw 100 100)) (taskId := some 3)
  |>.addTest "an invalid amount comes before the balance" (do
      return assertEqual ((Except.error .notMultipleOfTen : Except CashMachine.WithdrawError Nat)) (CashMachine.withdraw 10 45)) (taskId := some 3)
  |>.addTest "withdrawing zero" (do
      return assertEqual ((Except.error .notPositive : Except CashMachine.WithdrawError Nat)) (CashMachine.withdraw 100 0)) (taskId := some 3)
  |>.addTest "a new balance" (do
      return assertEqual "Done. Your balance is 70." (CashMachine.describe ((Except.ok 70 : Except CashMachine.WithdrawError Nat)))) (taskId := some 4)
  |>.addTest "no amount" (do
      return assertEqual "Please enter an amount." (CashMachine.describe ((Except.error .notPositive : Except CashMachine.WithdrawError Nat)))) (taskId := some 4)
  |>.addTest "describing an amount that is not a multiple of ten" (do
      return assertEqual "Please enter a multiple of 10." (CashMachine.describe ((Except.error .notMultipleOfTen : Except CashMachine.WithdrawError Nat)))) (taskId := some 4)
  |>.addTest "describing a balance that is too low" (do
      return assertEqual "Not enough money." (CashMachine.describe ((Except.error .insufficientFunds : Except CashMachine.WithdrawError Nat)))) (taskId := some 4)
  |>.addTest "keeping the new balance after a valid withdrawal" (do
      return assertEqual 70 (CashMachine.withdrawOrKeep 100 30)) (taskId := some 5)
  |>.addTest "keeping the old balance when there is not enough money" (do
      return assertEqual 100 (CashMachine.withdrawOrKeep 100 300)) (taskId := some 5)
  |>.addTest "an invalid amount" (do
      return assertEqual 100 (CashMachine.withdrawOrKeep 100 15)) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [cashMachineTests]
