import LeanTest
import CollatzExplorer

open LeanTest

def collatzExplorerTests : TestSuite :=
  (TestSuite.empty "CollatzExplorer")
  |>.addTest "a four-digit number" (do
      return assertEqual 10 (CollatzExplorer.digitSum 2026)) (taskId := some 1)
  |>.addTest "a single digit" (do
      return assertEqual 7 (CollatzExplorer.digitSum 7)) (taskId := some 1)
  |>.addTest "zero" (do
      return assertEqual 0 (CollatzExplorer.digitSum 0)) (taskId := some 1)
  |>.addTest "a large number" (do
      return assertEqual 45 (CollatzExplorer.digitSum 9876543210)) (taskId := some 1)
  |>.addTest "six" (do
      return assertEqual [1, 1, 0] (CollatzExplorer.toBinary 6)) (taskId := some 2)
  |>.addTest "zero" (do
      return assertEqual [0] (CollatzExplorer.toBinary 0)) (taskId := some 2)
  |>.addTest "one" (do
      return assertEqual [1] (CollatzExplorer.toBinary 1)) (taskId := some 2)
  |>.addTest "a power of two" (do
      return assertEqual [1, 0, 0, 0, 0] (CollatzExplorer.toBinary 16)) (taskId := some 2)
  |>.addTest "all ones" (do
      return assertEqual [1, 1, 1, 1, 1] (CollatzExplorer.toBinary 31)) (taskId := some 2)
  |>.addTest "a common divisor" (do
      return assertEqual 6 (CollatzExplorer.greatestDivisor 48 18)) (taskId := some 3)
  |>.addTest "the second number is zero" (do
      return assertEqual 7 (CollatzExplorer.greatestDivisor 7 0)) (taskId := some 3)
  |>.addTest "the first number is smaller" (do
      return assertEqual 6 (CollatzExplorer.greatestDivisor 18 48)) (taskId := some 3)
  |>.addTest "numbers without a common divisor" (do
      return assertEqual 1 (CollatzExplorer.greatestDivisor 17 5)) (taskId := some 3)
  |>.addTest "one takes no steps" (do
      return assertEqual 0 (CollatzExplorer.collatzSteps 1)) (taskId := some 4)
  |>.addTest "a power of two" (do
      return assertEqual 4 (CollatzExplorer.collatzSteps 16)) (taskId := some 4)
  |>.addTest "six" (do
      return assertEqual 8 (CollatzExplorer.collatzSteps 6)) (taskId := some 4)
  |>.addTest "twenty-seven takes a long time" (do
      return assertEqual 111 (CollatzExplorer.collatzSteps 27)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [collatzExplorerTests]
