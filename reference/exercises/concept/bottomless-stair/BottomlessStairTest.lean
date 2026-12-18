import LeanTest
import BottomlessStair

open LeanTest

def bottomlessStairTests : TestSuite :=
  (TestSuite.empty "BottomlessStair")
  |>.addTest "a four-digit number" (do
      return assertEqual 10 (BottomlessStair.digitSum 2026)) (taskId := some 1)
  |>.addTest "a single digit" (do
      return assertEqual 7 (BottomlessStair.digitSum 7)) (taskId := some 1)
  |>.addTest "zero" (do
      return assertEqual 0 (BottomlessStair.digitSum 0)) (taskId := some 1)
  |>.addTest "a large number" (do
      return assertEqual 45 (BottomlessStair.digitSum 9876543210)) (taskId := some 1)
  |>.addTest "six" (do
      return assertEqual [1, 1, 0] (BottomlessStair.toBinary 6)) (taskId := some 2)
  |>.addTest "zero in binary" (do
      return assertEqual [0] (BottomlessStair.toBinary 0)) (taskId := some 2)
  |>.addTest "one" (do
      return assertEqual [1] (BottomlessStair.toBinary 1)) (taskId := some 2)
  |>.addTest "a power of two" (do
      return assertEqual [1, 0, 0, 0, 0] (BottomlessStair.toBinary 16)) (taskId := some 2)
  |>.addTest "all ones" (do
      return assertEqual [1, 1, 1, 1, 1] (BottomlessStair.toBinary 31)) (taskId := some 2)
  |>.addTest "a common divisor" (do
      return assertEqual 6 (BottomlessStair.gcd 48 18)) (taskId := some 3)
  |>.addTest "the second number is zero" (do
      return assertEqual 7 (BottomlessStair.gcd 7 0)) (taskId := some 3)
  |>.addTest "the first number is smaller" (do
      return assertEqual 6 (BottomlessStair.gcd 18 48)) (taskId := some 3)
  |>.addTest "numbers without a common divisor" (do
      return assertEqual 1 (BottomlessStair.gcd 17 5)) (taskId := some 3)
  |>.addTest "starting on the floor" (do
      return assertEqual 1 (BottomlessStair.highestLanding 1)) (taskId := some 4)
  |>.addTest "a power of two only goes down" (do
      return assertEqual 16 (BottomlessStair.highestLanding 16)) (taskId := some 4)
  |>.addTest "starting from landing six" (do
      return assertEqual 16 (BottomlessStair.highestLanding 6)) (taskId := some 4)
  |>.addTest "starting from landing seven" (do
      return assertEqual 52 (BottomlessStair.highestLanding 7)) (taskId := some 4)
  |>.addTest "landing twenty-seven climbs very high" (do
      return assertEqual 9232 (BottomlessStair.highestLanding 27)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [bottomlessStairTests]
