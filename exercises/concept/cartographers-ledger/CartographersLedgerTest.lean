import LeanTest
import CartographersLedger

open LeanTest

def cartographersLedgerTests : TestSuite :=
  (TestSuite.empty "CartographersLedger")
  |>.addTest "the price of one map" (do
      return assertEqual 50 CartographersLedger.mapPrice) (taskId := some 1)
  |>.addTest "takings from selling some maps" (do
      return assertEqual 500 (CartographersLedger.takings 10)) (taskId := some 2)
  |>.addTest "takings from selling no maps" (do
      return assertEqual 0 (CartographersLedger.takings 0)) (taskId := some 2)
  |>.addTest "balance after paying expenses" (do
      return assertEqual 470 (CartographersLedger.balance 10 30)) (taskId := some 3)
  |>.addTest "balance with no sales and no expenses" (do
      return assertEqual 0 (CartographersLedger.balance 0 0)) (taskId := some 3)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [cartographersLedgerTests]
