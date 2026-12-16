import LeanTest
import SleepingGriffin

open LeanTest

def sleepingGriffinTests : TestSuite :=
  (TestSuite.empty "SleepingGriffin")
  |>.addTest "the usual" (do
      return assertEqual 4 SleepingGriffin.mealPrice) (taskId := some 1)
  |>.addTest "three ladles" (do
      return assertEqual 6 (SleepingGriffin.mealPrice 3)) (taskId := some 1)
  |>.addTest "the usual with bread" (do
      return assertEqual 5 (SleepingGriffin.mealPrice (bread := true))) (taskId := some 1)
  |>.addTest "one ladle with bread" (do
      return assertEqual 3 (SleepingGriffin.mealPrice 1 true)) (taskId := some 1)
  |>.addTest "three of the usual" (do
      return assertEqual 12 (SleepingGriffin.tablePrice 3)) (taskId := some 2)
  |>.addTest "two of the usual with bread" (do
      return assertEqual 10 (SleepingGriffin.tablePrice 2 (bread := true))) (taskId := some 2)
  |>.addTest "two single ladles with bread" (do
      return assertEqual 6 (SleepingGriffin.tablePrice 2 1 true)) (taskId := some 2)
  |>.addTest "four meals of three ladles" (do
      return assertEqual 24 (SleepingGriffin.tablePrice 4 3)) (taskId := some 2)
  |>.addTest "the usual discount" (do
      return assertEqual 45 (SleepingGriffin.withDiscount 50)) (taskId := some 3)
  |>.addTest "a bigger discount" (do
      return assertEqual 40 (SleepingGriffin.withDiscount 50 (percent := 20))) (taskId := some 3)
  |>.addTest "the discount is rounded down" (do
      return assertEqual 14 (SleepingGriffin.withDiscount 15)) (taskId := some 3)
  |>.addTest "no discount" (do
      return assertEqual 30 (SleepingGriffin.withDiscount 30 0)) (taskId := some 3)
  |>.addTest "a small crew" (do
      return assertEqual 20 (SleepingGriffin.crewSupper 4)) (taskId := some 4)
  |>.addTest "a crew of ten gets the discount" (do
      return assertEqual 43 (SleepingGriffin.crewSupper 10)) (taskId := some 4)
  |>.addTest "a crew of nine does not get the discount" (do
      return assertEqual 45 (SleepingGriffin.crewSupper 9)) (taskId := some 4)
  |>.addTest "a large crew" (do
      return assertEqual 85 (SleepingGriffin.crewSupper 20)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [sleepingGriffinTests]
