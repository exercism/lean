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
  |>.addTest "zero in binary" (do
      return assertEqual [0] (CollatzExplorer.toBinary 0)) (taskId := some 2)
  |>.addTest "one" (do
      return assertEqual [1] (CollatzExplorer.toBinary 1)) (taskId := some 2)
  |>.addTest "a power of two" (do
      return assertEqual [1, 0, 0, 0, 0] (CollatzExplorer.toBinary 16)) (taskId := some 2)
  |>.addTest "all ones" (do
      return assertEqual [1, 1, 1, 1, 1] (CollatzExplorer.toBinary 31)) (taskId := some 2)
  |>.addTest "a common divisor" (do
      return assertEqual 6 (CollatzExplorer.gcd 48 18)) (taskId := some 3)
  |>.addTest "the second number is zero" (do
      return assertEqual 7 (CollatzExplorer.gcd 7 0)) (taskId := some 3)
  |>.addTest "the first number is smaller" (do
      return assertEqual 6 (CollatzExplorer.gcd 18 48)) (taskId := some 3)
  |>.addTest "numbers without a common divisor" (do
      return assertEqual 1 (CollatzExplorer.gcd 17 5)) (taskId := some 3)
  |>.addTest "the peak of one" (do
      return assertEqual 1 (CollatzExplorer.collatzPeak 1)) (taskId := some 4)
  |>.addTest "a power of two starts at its peak" (do
      return assertEqual 16 (CollatzExplorer.collatzPeak 16)) (taskId := some 4)
  |>.addTest "the peak of six" (do
      return assertEqual 16 (CollatzExplorer.collatzPeak 6)) (taskId := some 4)
  |>.addTest "the peak of seven" (do
      return assertEqual 52 (CollatzExplorer.collatzPeak 7)) (taskId := some 4)
  |>.addTest "twenty-seven climbs very high" (do
      return assertEqual 9232 (CollatzExplorer.collatzPeak 27)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [collatzExplorerTests]
