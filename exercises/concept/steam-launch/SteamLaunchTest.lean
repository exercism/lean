import LeanTest
import SteamLaunch

open LeanTest

def steamLaunchTests : TestSuite :=
  (TestSuite.empty "SteamLaunch")
  |>.addTest "a short trip" (do
      return assertEqual 15 (SteamLaunch.coalNeeded 250 6)) (taskId := some 1)
  |>.addTest "a fractional coal use" (do
      return assertEqual 9 (SteamLaunch.coalNeeded 120 7.5)) (taskId := some 1)
  |>.addTest "a fractional result" (do
      return assertEqual 2.5 (SteamLaunch.coalNeeded 50 5)) (taskId := some 1)
  |>.addTest "a cost with a fraction" (do
      return assertEqual 22.5 (SteamLaunch.coalCost 250 6 1.5)) (taskId := some 2)
  |>.addTest "a whole cost" (do
      return assertEqual 18 (SteamLaunch.coalCost 120 7.5 2)) (taskId := some 2)
  |>.addTest "no distance costs nothing" (do
      return assertEqual 0 (SteamLaunch.coalCost 0 7.5 2)) (taskId := some 2)
  |>.addTest "a trip of a few hours" (do
      return assertEqual 3.75 (SteamLaunch.travelHours 300 80)) (taskId := some 3)
  |>.addTest "a trip of one and a half hours" (do
      return assertEqual 1.5 (SteamLaunch.travelHours 90 60)) (taskId := some 3)
  |>.addTest "a quarter of an hour" (do
      return assertEqual 0.25 (SteamLaunch.travelHours 25 100)) (taskId := some 3)
  |>.addTest "two stops" (do
      return assertEqual 2 (SteamLaunch.coalingStops 2500 50 5)) (taskId := some 4)
  |>.addTest "no stops on a short trip" (do
      return assertEqual 0 (SteamLaunch.coalingStops 800 50 5)) (taskId := some 4)
  |>.addTest "no stop when one bunker is exactly enough" (do
      return assertEqual 0 (SteamLaunch.coalingStops 1000 50 5)) (taskId := some 4)
  |>.addTest "one stop just past the range" (do
      return assertEqual 1 (SteamLaunch.coalingStops 1001 50 5)) (taskId := some 4)
  |>.addTest "a launch that burns more coal" (do
      return assertEqual 1 (SteamLaunch.coalingStops 1000 40 8)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [steamLaunchTests]
