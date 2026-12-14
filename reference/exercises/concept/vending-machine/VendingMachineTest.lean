import LeanTest
import VendingMachine

open LeanTest

def vendingMachineTests : TestSuite :=
  (TestSuite.empty "VendingMachine")
  |>.addTest "code 1 is chips" (do
      return assertEqual "chips" (VendingMachine.snackName 1)) (taskId := some 1)
  |>.addTest "code 2 is cookies" (do
      return assertEqual "cookies" (VendingMachine.snackName 2)) (taskId := some 1)
  |>.addTest "code 3 is pretzels" (do
      return assertEqual "pretzels" (VendingMachine.snackName 3)) (taskId := some 1)
  |>.addTest "code 0 is unknown" (do
      return assertEqual "unknown" (VendingMachine.snackName 0)) (taskId := some 1)
  |>.addTest "code 7 is unknown" (do
      return assertEqual "unknown" (VendingMachine.snackName 7)) (taskId := some 1)
  |>.addTest "an uppercase A" (do
      return assertEqual 1 (VendingMachine.rowOf ('A'))) (taskId := some 2)
  |>.addTest "an uppercase B" (do
      return assertEqual 2 (VendingMachine.rowOf ('B'))) (taskId := some 2)
  |>.addTest "a lowercase c" (do
      return assertEqual 3 (VendingMachine.rowOf ('c'))) (taskId := some 2)
  |>.addTest "a lowercase a" (do
      return assertEqual 1 (VendingMachine.rowOf ('a'))) (taskId := some 2)
  |>.addTest "another letter" (do
      return assertEqual 0 (VendingMachine.rowOf ('D'))) (taskId := some 2)
  |>.addTest "a symbol" (do
      return assertEqual 0 (VendingMachine.rowOf ('?'))) (taskId := some 2)
  |>.addTest "row 1 for a customer" (do
      return assertEqual 2 (VendingMachine.price 1 false)) (taskId := some 3)
  |>.addTest "row 1 for a member" (do
      return assertEqual 2 (VendingMachine.price 1 true)) (taskId := some 3)
  |>.addTest "row 2 for a customer" (do
      return assertEqual 3 (VendingMachine.price 2 false)) (taskId := some 3)
  |>.addTest "row 2 for a member" (do
      return assertEqual 2 (VendingMachine.price 2 true)) (taskId := some 3)
  |>.addTest "row 3 for a customer" (do
      return assertEqual 4 (VendingMachine.price 3 false)) (taskId := some 3)
  |>.addTest "row 3 for a member" (do
      return assertEqual 3 (VendingMachine.price 3 true)) (taskId := some 3)
  |>.addTest "a row that does not exist" (do
      return assertEqual 0 (VendingMachine.price 5 true)) (taskId := some 3)
  |>.addTest "no coins" (do
      return assertEqual "No change" (VendingMachine.changeMessage 0)) (taskId := some 4)
  |>.addTest "one coin" (do
      return assertEqual "1 coin returned" (VendingMachine.changeMessage 1)) (taskId := some 4)
  |>.addTest "two coins" (do
      return assertEqual "2 coins returned" (VendingMachine.changeMessage 2)) (taskId := some 4)
  |>.addTest "many coins" (do
      return assertEqual "12 coins returned" (VendingMachine.changeMessage 12)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [vendingMachineTests]
