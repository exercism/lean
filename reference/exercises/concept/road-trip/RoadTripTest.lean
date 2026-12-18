import LeanTest
import RoadTrip

open LeanTest

def roadTripTests : TestSuite :=
  (TestSuite.empty "RoadTrip")
  |>.addTest "a short trip" (do
      return assertEqual 15 (RoadTrip.fuelNeeded 250 6)) (taskId := some 1)
  |>.addTest "a fractional fuel use" (do
      return assertEqual 9 (RoadTrip.fuelNeeded 120 7.5)) (taskId := some 1)
  |>.addTest "a fractional result" (do
      return assertEqual 2.5 (RoadTrip.fuelNeeded 50 5)) (taskId := some 1)
  |>.addTest "a cost with cents" (do
      return assertEqual 22.5 (RoadTrip.fuelCost 250 6 1.5)) (taskId := some 2)
  |>.addTest "a whole cost" (do
      return assertEqual 18 (RoadTrip.fuelCost 120 7.5 2)) (taskId := some 2)
  |>.addTest "no distance costs nothing" (do
      return assertEqual 0 (RoadTrip.fuelCost 0 7.5 2)) (taskId := some 2)
  |>.addTest "a trip of a few hours" (do
      return assertEqual 3.75 (RoadTrip.travelHours 300 80)) (taskId := some 3)
  |>.addTest "a trip of one and a half hours" (do
      return assertEqual 1.5 (RoadTrip.travelHours 90 60)) (taskId := some 3)
  |>.addTest "a quarter of an hour" (do
      return assertEqual 0.25 (RoadTrip.travelHours 25 100)) (taskId := some 3)
  |>.addTest "two stops" (do
      return assertEqual 2 (RoadTrip.refuelStops 2500 50 5)) (taskId := some 4)
  |>.addTest "no stops on a short trip" (do
      return assertEqual 0 (RoadTrip.refuelStops 800 50 5)) (taskId := some 4)
  |>.addTest "no stop when one tank is exactly enough" (do
      return assertEqual 0 (RoadTrip.refuelStops 1000 50 5)) (taskId := some 4)
  |>.addTest "one stop just past the range" (do
      return assertEqual 1 (RoadTrip.refuelStops 1001 50 5)) (taskId := some 4)
  |>.addTest "a car that uses more fuel" (do
      return assertEqual 1 (RoadTrip.refuelStops 1000 40 8)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [roadTripTests]
