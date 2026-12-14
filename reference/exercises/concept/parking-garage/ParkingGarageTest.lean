import LeanTest
import ParkingGarage

open LeanTest

def parkingGarageTests : TestSuite :=
  (TestSuite.empty "ParkingGarage")
  |>.addTest "a five-hour stay is long" (do
      return assertEqual true (ParkingGarage.isLongStay 5)) (taskId := some 1)
  |>.addTest "a three-hour stay is not long" (do
      return assertEqual false (ParkingGarage.isLongStay 3)) (taskId := some 1)
  |>.addTest "a four-hour stay is long" (do
      return assertEqual true (ParkingGarage.isLongStay 4)) (taskId := some 1)
  |>.addTest "one hour costs 4 per hour" (do
      return assertEqual 4 (ParkingGarage.hourlyRate 1)) (taskId := some 2)
  |>.addTest "two hours cost 4 per hour" (do
      return assertEqual 4 (ParkingGarage.hourlyRate 2)) (taskId := some 2)
  |>.addTest "three hours cost 3 per hour" (do
      return assertEqual 3 (ParkingGarage.hourlyRate 3)) (taskId := some 2)
  |>.addTest "five hours cost 3 per hour" (do
      return assertEqual 3 (ParkingGarage.hourlyRate 5)) (taskId := some 2)
  |>.addTest "six hours cost 2 per hour" (do
      return assertEqual 2 (ParkingGarage.hourlyRate 6)) (taskId := some 2)
  |>.addTest "four hours on a weekday" (do
      return assertEqual 12 (ParkingGarage.fee 4 false)) (taskId := some 3)
  |>.addTest "four hours on a weekend" (do
      return assertEqual 17 (ParkingGarage.fee 4 true)) (taskId := some 3)
  |>.addTest "two hours on a weekday" (do
      return assertEqual 8 (ParkingGarage.fee 2 false)) (taskId := some 3)
  |>.addTest "nine hours on a weekday" (do
      return assertEqual 18 (ParkingGarage.fee 9 false)) (taskId := some 3)
  |>.addTest "a fee below the cap is unchanged" (do
      return assertEqual 17 (ParkingGarage.cappedFee 4 true)) (taskId := some 4)
  |>.addTest "a fee above the cap is capped" (do
      return assertEqual 20 (ParkingGarage.cappedFee 9 true)) (taskId := some 4)
  |>.addTest "a fee of exactly the cap" (do
      return assertEqual 20 (ParkingGarage.cappedFee 10 false)) (taskId := some 4)
  |>.addTest "a long weekday stay is capped" (do
      return assertEqual 20 (ParkingGarage.cappedFee 12 false)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [parkingGarageTests]
