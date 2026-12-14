import LeanTest
import MarathonTraining

open LeanTest

def marathonTrainingTests : TestSuite :=
  (TestSuite.empty "MarathonTraining")
  |>.addTest "a streak in the middle" (do
      return assertEqual 3 (MarathonTraining.longestStreak [5, 0, 3, 4, 6, 0, 8])) (taskId := some 1)
  |>.addTest "only rest days" (do
      return assertEqual 0 (MarathonTraining.longestStreak [0, 0])) (taskId := some 1)
  |>.addTest "an empty log" (do
      return assertEqual 0 (MarathonTraining.longestStreak (([] : List Nat)))) (taskId := some 1)
  |>.addTest "a streak at the end" (do
      return assertEqual 4 (MarathonTraining.longestStreak [4, 0, 2, 3, 5, 5])) (taskId := some 1)
  |>.addTest "no rest days" (do
      return assertEqual 2 (MarathonTraining.longestStreak [3, 3])) (taskId := some 1)
  |>.addTest "several weeks" (do
      return assertEqual 6 (MarathonTraining.weeksToGoal 10 2 21)) (taskId := some 2)
  |>.addTest "the goal is already reached" (do
      return assertEqual 0 (MarathonTraining.weeksToGoal 25 3 20)) (taskId := some 2)
  |>.addTest "reaching the goal exactly" (do
      return assertEqual 2 (MarathonTraining.weeksToGoal 10 5 20)) (taskId := some 2)
  |>.addTest "small steps" (do
      return assertEqual 12 (MarathonTraining.weeksToGoal 30 1 42)) (taskId := some 2)
  |>.addTest "a long run on day 3" (do
      return assertEqual (some 3) (MarathonTraining.firstLongRun [5, 0, 12, 15] 10)) (taskId := some 3)
  |>.addTest "no long run" (do
      return assertEqual ((none : Option Nat)) (MarathonTraining.firstLongRun [5, 8] 10)) (taskId := some 3)
  |>.addTest "an empty log" (do
      return assertEqual ((none : Option Nat)) (MarathonTraining.firstLongRun (([] : List Nat)) 10)) (taskId := some 3)
  |>.addTest "a run of exactly the limit on day 1" (do
      return assertEqual (some 1) (MarathonTraining.firstLongRun [10, 20] 10)) (taskId := some 3)
  |>.addTest "five weeks" (do
      return assertEqual [10, 12, 14, 8, 18] (MarathonTraining.trainingPlan 10 5)) (taskId := some 4)
  |>.addTest "no weeks" (do
      return assertEqual (([] : List Nat)) (MarathonTraining.trainingPlan 10 0)) (taskId := some 4)
  |>.addTest "two recovery weeks" (do
      return assertEqual [20, 22, 24, 13, 28, 30, 32, 17] (MarathonTraining.trainingPlan 20 8)) (taskId := some 4)
  |>.addTest "a single week" (do
      return assertEqual [15] (MarathonTraining.trainingPlan 15 1)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [marathonTrainingTests]
