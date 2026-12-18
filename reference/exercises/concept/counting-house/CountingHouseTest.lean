import LeanTest
import CountingHouse

open LeanTest

instance [BEq ε] [BEq α] : BEq (Except ε α) where
  beq
    | .ok a, .ok b => a == b
    | .error a, .error b => a == b
    | _, _ => false

def countingHouseTests : TestSuite :=
  (TestSuite.empty "CountingHouse")
  |>.addTest "the three errors" (do
      return assertEqual ([CountingHouse.WithdrawError.notPositive, CountingHouse.WithdrawError.notMultipleOfTen, CountingHouse.WithdrawError.insufficientFunds]) ([CountingHouse.WithdrawError.notPositive, CountingHouse.WithdrawError.notMultipleOfTen, CountingHouse.WithdrawError.insufficientFunds])) (taskId := some 1)
  |>.addTest "a valid amount" (do
      return assertEqual ((Except.ok 50 : Except CountingHouse.WithdrawError Nat)) (CountingHouse.checkAmount 50)) (taskId := some 2)
  |>.addTest "zero" (do
      return assertEqual ((Except.error .notPositive : Except CountingHouse.WithdrawError Nat)) (CountingHouse.checkAmount 0)) (taskId := some 2)
  |>.addTest "not a multiple of ten" (do
      return assertEqual ((Except.error .notMultipleOfTen : Except CountingHouse.WithdrawError Nat)) (CountingHouse.checkAmount 45)) (taskId := some 2)
  |>.addTest "the smallest amount" (do
      return assertEqual ((Except.ok 10 : Except CountingHouse.WithdrawError Nat)) (CountingHouse.checkAmount 10)) (taskId := some 2)
  |>.addTest "a valid withdrawal" (do
      return assertEqual ((Except.ok 70 : Except CountingHouse.WithdrawError Nat)) (CountingHouse.withdraw 100 30)) (taskId := some 3)
  |>.addTest "not enough on the account" (do
      return assertEqual ((Except.error .insufficientFunds : Except CountingHouse.WithdrawError Nat)) (CountingHouse.withdraw 100 300)) (taskId := some 3)
  |>.addTest "the whole balance" (do
      return assertEqual ((Except.ok 0 : Except CountingHouse.WithdrawError Nat)) (CountingHouse.withdraw 100 100)) (taskId := some 3)
  |>.addTest "an invalid amount comes before the balance" (do
      return assertEqual ((Except.error .notMultipleOfTen : Except CountingHouse.WithdrawError Nat)) (CountingHouse.withdraw 10 45)) (taskId := some 3)
  |>.addTest "withdrawing zero" (do
      return assertEqual ((Except.error .notPositive : Except CountingHouse.WithdrawError Nat)) (CountingHouse.withdraw 100 0)) (taskId := some 3)
  |>.addTest "a new balance" (do
      return assertEqual "Paid. Your balance is 70." (CountingHouse.describe ((Except.ok 70 : Except CountingHouse.WithdrawError Nat)))) (taskId := some 4)
  |>.addTest "no amount" (do
      return assertEqual "Name an amount." (CountingHouse.describe ((Except.error .notPositive : Except CountingHouse.WithdrawError Nat)))) (taskId := some 4)
  |>.addTest "describing an amount that is not a multiple of ten" (do
      return assertEqual "Name a multiple of 10." (CountingHouse.describe ((Except.error .notMultipleOfTen : Except CountingHouse.WithdrawError Nat)))) (taskId := some 4)
  |>.addTest "describing a balance that is too low" (do
      return assertEqual "Your account holds less than that." (CountingHouse.describe ((Except.error .insufficientFunds : Except CountingHouse.WithdrawError Nat)))) (taskId := some 4)
  |>.addTest "keeping the new balance after a valid withdrawal" (do
      return assertEqual 70 (CountingHouse.withdrawOrKeep 100 30)) (taskId := some 5)
  |>.addTest "keeping the old balance when there is not enough on the account" (do
      return assertEqual 100 (CountingHouse.withdrawOrKeep 100 300)) (taskId := some 5)
  |>.addTest "an invalid amount" (do
      return assertEqual 100 (CountingHouse.withdrawOrKeep 100 15)) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [countingHouseTests]
