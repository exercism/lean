import LeanTest
import LongMarch

open LeanTest

def longMarchTests : TestSuite :=
  (TestSuite.empty "LongMarch")
  |>.addTest "three days" (do
      return assertEqual 13500 (LongMarch.totalPaces [4000, 6500, 3000])) (taskId := some 1)
  |>.addTest "no days" (do
      return assertEqual 0 (LongMarch.totalPaces ([]))) (taskId := some 1)
  |>.addTest "one day" (do
      return assertEqual 12345 (LongMarch.totalPaces [12345])) (taskId := some 1)
  |>.addTest "a very long march" (do
      return assertEqual 1000000 (LongMarch.totalPaces (List.replicate 100000 10))) (taskId := some 1)
  |>.addTest "the best day in the middle" (do
      return assertEqual 6500 (LongMarch.bestDay [4000, 6500, 3000])) (taskId := some 2)
  |>.addTest "the best day at the end" (do
      return assertEqual 3000 (LongMarch.bestDay [1000, 2000, 3000])) (taskId := some 2)
  |>.addTest "no best day without days" (do
      return assertEqual 0 (LongMarch.bestDay ([]))) (taskId := some 2)
  |>.addTest "reaching the goal on the second day" (do
      return assertEqual (some 2) (LongMarch.daysToGoal [4000, 6500, 3000] 10000)) (taskId := some 3)
  |>.addTest "never reaching the goal" (do
      return assertEqual (none) (LongMarch.daysToGoal [4000, 6500, 3000] 20000)) (taskId := some 3)
  |>.addTest "reaching the goal exactly on the last day" (do
      return assertEqual (some 3) (LongMarch.daysToGoal [4000, 6500, 3000] 13500)) (taskId := some 3)
  |>.addTest "reaching the goal on the first day" (do
      return assertEqual (some 1) (LongMarch.daysToGoal [9000, 100] 5000)) (taskId := some 3)
  |>.addTest "no goal reached without days" (do
      return assertEqual (none) (LongMarch.daysToGoal ([]) 5000)) (taskId := some 3)
  |>.addTest "the longest streak at the end" (do
      return assertEqual 3 (LongMarch.longestStreak [8000, 9000, 2000, 8500, 9500, 10000] 8000)) (taskId := some 4)
  |>.addTest "the longest streak at the start" (do
      return assertEqual 2 (LongMarch.longestStreak [8000, 9000, 2000, 8500] 8000)) (taskId := some 4)
  |>.addTest "no streak" (do
      return assertEqual 0 (LongMarch.longestStreak [1000, 2000] 8000)) (taskId := some 4)
  |>.addTest "every day is part of the streak" (do
      return assertEqual 4 (LongMarch.longestStreak [9000, 9000, 9000, 9000] 8000)) (taskId := some 4)
  |>.addTest "no streak without days" (do
      return assertEqual 0 (LongMarch.longestStreak ([]) 8000)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [longMarchTests]
