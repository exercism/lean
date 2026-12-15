import LeanTest
import MarathonTraining

open LeanTest

def marathonTrainingTests : TestSuite :=
  (TestSuite.empty "MarathonTraining")
  |>.addTest "a log longer than a week" (do
      return assertEqual 26 (MarathonTraining.firstWeekDistance [5, 0, 3, 4, 6, 0, 8, 10])) (taskId := some 1)
  |>.addTest "a log shorter than a week" (do
      return assertEqual 8 (MarathonTraining.firstWeekDistance [4, 0, 4])) (taskId := some 1)
  |>.addTest "an empty log" (do
      return assertEqual 0 (MarathonTraining.firstWeekDistance (([] : List Nat)))) (taskId := some 1)
  |>.addTest "exactly one week" (do
      return assertEqual 28 (MarathonTraining.firstWeekDistance [1, 2, 3, 4, 5, 6, 7])) (taskId := some 1)
  |>.addTest "only rest days" (do
      return assertEqual 0 (MarathonTraining.firstWeekDistance [0, 0, 0, 0, 0, 0, 0, 9])) (taskId := some 1)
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
  |>.addTest "no long run in an empty log" (do
      return assertEqual ((none : Option Nat)) (MarathonTraining.firstLongRun (([] : List Nat)) 10)) (taskId := some 3)
  |>.addTest "a run of exactly the threshold distance on day 1" (do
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
