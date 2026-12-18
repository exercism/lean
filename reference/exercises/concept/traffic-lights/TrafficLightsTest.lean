import LeanTest
import TrafficLights

open LeanTest

def trafficLightsTests : TestSuite :=
  (TestSuite.empty "TrafficLights")
  |>.addTest "the three colors" (do
      return assertEqual ([TrafficLights.Light.red, TrafficLights.Light.yellow, TrafficLights.Light.green]) ([TrafficLights.Light.red, TrafficLights.Light.yellow, TrafficLights.Light.green])) (taskId := some 1)
  |>.addTest "two different colors" (do
      return assertEqual false (TrafficLights.Light.red == TrafficLights.Light.green)) (taskId := some 1)
  |>.addTest "green changes to yellow" (do
      return assertEqual (TrafficLights.Light.yellow) (TrafficLights.next (TrafficLights.Light.green))) (taskId := some 2)
  |>.addTest "yellow changes to red" (do
      return assertEqual (TrafficLights.Light.red) (TrafficLights.next (TrafficLights.Light.yellow))) (taskId := some 2)
  |>.addTest "red changes to green" (do
      return assertEqual (TrafficLights.Light.green) (TrafficLights.next (TrafficLights.Light.red))) (taskId := some 2)
  |>.addTest "a car on green" (do
      return assertEqual true (TrafficLights.canGo (TrafficLights.Light.green) false)) (taskId := some 3)
  |>.addTest "a car on yellow" (do
      return assertEqual false (TrafficLights.canGo (TrafficLights.Light.yellow) false)) (taskId := some 3)
  |>.addTest "a car on red" (do
      return assertEqual false (TrafficLights.canGo (TrafficLights.Light.red) false)) (taskId := some 3)
  |>.addTest "an ambulance on red" (do
      return assertEqual true (TrafficLights.canGo (TrafficLights.Light.red) true)) (taskId := some 3)
  |>.addTest "an ambulance on green" (do
      return assertEqual true (TrafficLights.canGo (TrafficLights.Light.green) true)) (taskId := some 3)
  |>.addTest "red normally" (do
      return assertEqual 30 (TrafficLights.duration (TrafficLights.Light.red) false)) (taskId := some 4)
  |>.addTest "red in rush hour" (do
      return assertEqual 20 (TrafficLights.duration (TrafficLights.Light.red) true)) (taskId := some 4)
  |>.addTest "yellow normally" (do
      return assertEqual 5 (TrafficLights.duration (TrafficLights.Light.yellow) false)) (taskId := some 4)
  |>.addTest "yellow in rush hour" (do
      return assertEqual 5 (TrafficLights.duration (TrafficLights.Light.yellow) true)) (taskId := some 4)
  |>.addTest "green normally" (do
      return assertEqual 45 (TrafficLights.duration (TrafficLights.Light.green) false)) (taskId := some 4)
  |>.addTest "green in rush hour" (do
      return assertEqual 60 (TrafficLights.duration (TrafficLights.Light.green) true)) (taskId := some 4)
  |>.addTest "a normal cycle" (do
      return assertEqual 80 (TrafficLights.cycleTime false)) (taskId := some 5)
  |>.addTest "a rush hour cycle" (do
      return assertEqual 85 (TrafficLights.cycleTime true)) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [trafficLightsTests]
