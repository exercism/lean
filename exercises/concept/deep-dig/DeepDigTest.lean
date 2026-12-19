import LeanTest
import DeepDig

open LeanTest

def deepDigTests : TestSuite :=
  (TestSuite.empty "DeepDig")
  |>.addTest "a log longer than a week" (do
      return assertEqual 26 (DeepDig.firstWeekDug [5, 0, 3, 4, 6, 0, 8, 10])) (taskId := some 1)
  |>.addTest "a log shorter than a week" (do
      return assertEqual 8 (DeepDig.firstWeekDug [4, 0, 4])) (taskId := some 1)
  |>.addTest "an empty log" (do
      return assertEqual 0 (DeepDig.firstWeekDug (([] : List Nat)))) (taskId := some 1)
  |>.addTest "exactly one week" (do
      return assertEqual 28 (DeepDig.firstWeekDug [1, 2, 3, 4, 5, 6, 7])) (taskId := some 1)
  |>.addTest "a week without digging" (do
      return assertEqual 0 (DeepDig.firstWeekDug [0, 0, 0, 0, 0, 0, 0, 9])) (taskId := some 1)
  |>.addTest "several days" (do
      return assertEqual 6 (DeepDig.daysToLift 10 2 21)) (taskId := some 2)
  |>.addTest "the winch is already strong enough" (do
      return assertEqual 0 (DeepDig.daysToLift 25 3 20)) (taskId := some 2)
  |>.addTest "reaching the weight exactly" (do
      return assertEqual 2 (DeepDig.daysToLift 10 5 20)) (taskId := some 2)
  |>.addTest "a winch that grows slowly" (do
      return assertEqual 12 (DeepDig.daysToLift 30 1 42)) (taskId := some 2)
  |>.addTest "a good day on day 3" (do
      return assertEqual (some 3) (DeepDig.firstGoodDay [5, 0, 12, 15] 10)) (taskId := some 3)
  |>.addTest "no good day" (do
      return assertEqual ((none : Option Nat)) (DeepDig.firstGoodDay [5, 8] 10)) (taskId := some 3)
  |>.addTest "no good day in an empty log" (do
      return assertEqual ((none : Option Nat)) (DeepDig.firstGoodDay (([] : List Nat)) 10)) (taskId := some 3)
  |>.addTest "a day of exactly the threshold on day 1" (do
      return assertEqual (some 1) (DeepDig.firstGoodDay [10, 20] 10)) (taskId := some 3)
  |>.addTest "five shifts" (do
      return assertEqual [10, 12, 14, 8, 18] (DeepDig.digPlan 10 5)) (taskId := some 4)
  |>.addTest "no shifts" (do
      return assertEqual (([] : List Nat)) (DeepDig.digPlan 10 0)) (taskId := some 4)
  |>.addTest "two shoring shifts" (do
      return assertEqual [20, 22, 24, 13, 28, 30, 32, 17] (DeepDig.digPlan 20 8)) (taskId := some 4)
  |>.addTest "a single shift" (do
      return assertEqual [15] (DeepDig.digPlan 15 1)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [deepDigTests]
