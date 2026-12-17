import LeanTest
import FerryToll

open LeanTest

def ferryTollTests : TestSuite :=
  (TestSuite.empty "FerryToll")
  |>.addTest "a five-hour crossing is long" (do
      return assertEqual true (FerryToll.isLongCrossing 5)) (taskId := some 1)
  |>.addTest "a three-hour crossing is not long" (do
      return assertEqual false (FerryToll.isLongCrossing 3)) (taskId := some 1)
  |>.addTest "a four-hour crossing is long" (do
      return assertEqual true (FerryToll.isLongCrossing 4)) (taskId := some 1)
  |>.addTest "one hour costs 4 per hour" (do
      return assertEqual 4 (FerryToll.hourlyRate 1)) (taskId := some 2)
  |>.addTest "two hours cost 4 per hour" (do
      return assertEqual 4 (FerryToll.hourlyRate 2)) (taskId := some 2)
  |>.addTest "three hours cost 3 per hour" (do
      return assertEqual 3 (FerryToll.hourlyRate 3)) (taskId := some 2)
  |>.addTest "five hours cost 3 per hour" (do
      return assertEqual 3 (FerryToll.hourlyRate 5)) (taskId := some 2)
  |>.addTest "six hours cost 2 per hour" (do
      return assertEqual 2 (FerryToll.hourlyRate 6)) (taskId := some 2)
  |>.addTest "four hours by day" (do
      return assertEqual 12 (FerryToll.toll 4 false)) (taskId := some 3)
  |>.addTest "four hours at night" (do
      return assertEqual 17 (FerryToll.toll 4 true)) (taskId := some 3)
  |>.addTest "two hours by day" (do
      return assertEqual 8 (FerryToll.toll 2 false)) (taskId := some 3)
  |>.addTest "nine hours by day" (do
      return assertEqual 18 (FerryToll.toll 9 false)) (taskId := some 3)
  |>.addTest "a toll below the cap is unchanged" (do
      return assertEqual 17 (FerryToll.cappedToll 4 true)) (taskId := some 4)
  |>.addTest "a toll above the cap is capped" (do
      return assertEqual 20 (FerryToll.cappedToll 9 true)) (taskId := some 4)
  |>.addTest "a toll of exactly the cap" (do
      return assertEqual 20 (FerryToll.cappedToll 10 false)) (taskId := some 4)
  |>.addTest "a long crossing by day is capped" (do
      return assertEqual 20 (FerryToll.cappedToll 12 false)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [ferryTollTests]
