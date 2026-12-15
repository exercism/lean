import LeanTest
import PocketMoney

open LeanTest

def pocketMoneyTests : TestSuite :=
  (TestSuite.empty "PocketMoney")
  |>.addTest "a positive balance" (do
      return assertEqual 350 (PocketMoney.balanceAfter 100 500 250)) (taskId := some 1)
  |>.addTest "a negative balance" (do
      return assertEqual (-150) (PocketMoney.balanceAfter 100 50 300)) (taskId := some 1)
  |>.addTest "starting below zero" (do
      return assertEqual 200 (PocketMoney.balanceAfter (-200) 500 100)) (taskId := some 1)
  |>.addTest "spending more than the allowance from zero" (do
      return assertEqual (-300) (PocketMoney.balanceAfter 0 100 400)) (taskId := some 1)
  |>.addTest "a few coins" (do
      return assertEqual (({ value := 123 } : PocketMoney.Cents)) (((({ fifties := 2, twenties := 1, tens := 0, ones := 3 } : PocketMoney.Coins) : PocketMoney.Cents)))) (taskId := some 2)
  |>.addTest "no coins" (do
      return assertEqual (({ value := 0 } : PocketMoney.Cents)) (((({ fifties := 0, twenties := 0, tens := 0, ones := 0 } : PocketMoney.Coins) : PocketMoney.Cents)))) (taskId := some 2)
  |>.addTest "every kind of coin" (do
      return assertEqual (({ value := 281 } : PocketMoney.Cents)) (((({ fifties := 4, twenties := 3, tens := 2, ones := 1 } : PocketMoney.Coins) : PocketMoney.Cents)))) (taskId := some 2)
  |>.addTest "enough money" (do
      return assertEqual true (PocketMoney.canAfford ({ fifties := 2, twenties := 1, tens := 0, ones := 3 } : PocketMoney.Coins) ({ value := 120 } : PocketMoney.Cents))) (taskId := some 3)
  |>.addTest "not enough money" (do
      return assertEqual false (PocketMoney.canAfford ({ fifties := 2, twenties := 1, tens := 0, ones := 3 } : PocketMoney.Coins) ({ value := 150 } : PocketMoney.Cents))) (taskId := some 3)
  |>.addTest "exactly enough money" (do
      return assertEqual true (PocketMoney.canAfford ({ fifties := 0, twenties := 0, tens := 3, ones := 2 } : PocketMoney.Coins) ({ value := 32 } : PocketMoney.Cents))) (taskId := some 3)
  |>.addTest "the debt of a negative balance" (do
      return assertEqual 150 (PocketMoney.debt (-150))) (taskId := some 4)
  |>.addTest "no debt with a positive balance" (do
      return assertEqual 0 (PocketMoney.debt 350)) (taskId := some 4)
  |>.addTest "a zero balance" (do
      return assertEqual 0 (PocketMoney.debt 0)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [pocketMoneyTests]
