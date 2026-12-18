import LeanTest
import TideGate

open LeanTest

def tideGateTests : TestSuite :=
  (TestSuite.empty "TideGate")
  |>.addTest "the three colors" (do
      return assertEqual ([TideGate.Lantern.red, TideGate.Lantern.amber, TideGate.Lantern.green]) ([TideGate.Lantern.red, TideGate.Lantern.amber, TideGate.Lantern.green])) (taskId := some 1)
  |>.addTest "two different colors" (do
      return assertEqual false (TideGate.Lantern.red == TideGate.Lantern.green)) (taskId := some 1)
  |>.addTest "green changes to amber" (do
      return assertEqual (TideGate.Lantern.amber) (TideGate.next (TideGate.Lantern.green))) (taskId := some 2)
  |>.addTest "amber changes to red" (do
      return assertEqual (TideGate.Lantern.red) (TideGate.next (TideGate.Lantern.amber))) (taskId := some 2)
  |>.addTest "red changes to green" (do
      return assertEqual (TideGate.Lantern.green) (TideGate.next (TideGate.Lantern.red))) (taskId := some 2)
  |>.addTest "a traveler on green" (do
      return assertEqual true (TideGate.canPass (TideGate.Lantern.green) false)) (taskId := some 3)
  |>.addTest "a traveler on amber" (do
      return assertEqual false (TideGate.canPass (TideGate.Lantern.amber) false)) (taskId := some 3)
  |>.addTest "a traveler on red" (do
      return assertEqual false (TideGate.canPass (TideGate.Lantern.red) false)) (taskId := some 3)
  |>.addTest "a token holder on red" (do
      return assertEqual true (TideGate.canPass (TideGate.Lantern.red) true)) (taskId := some 3)
  |>.addTest "a token holder on green" (do
      return assertEqual true (TideGate.canPass (TideGate.Lantern.green) true)) (taskId := some 3)
  |>.addTest "red in calm weather" (do
      return assertEqual 30 (TideGate.duration (TideGate.Lantern.red) false)) (taskId := some 4)
  |>.addTest "red in a storm" (do
      return assertEqual 20 (TideGate.duration (TideGate.Lantern.red) true)) (taskId := some 4)
  |>.addTest "amber in calm weather" (do
      return assertEqual 5 (TideGate.duration (TideGate.Lantern.amber) false)) (taskId := some 4)
  |>.addTest "amber in a storm" (do
      return assertEqual 5 (TideGate.duration (TideGate.Lantern.amber) true)) (taskId := some 4)
  |>.addTest "green in calm weather" (do
      return assertEqual 45 (TideGate.duration (TideGate.Lantern.green) false)) (taskId := some 4)
  |>.addTest "green in a storm" (do
      return assertEqual 60 (TideGate.duration (TideGate.Lantern.green) true)) (taskId := some 4)
  |>.addTest "a cycle in calm weather" (do
      return assertEqual 80 (TideGate.cycleTime false)) (taskId := some 5)
  |>.addTest "a cycle in a storm" (do
      return assertEqual 85 (TideGate.cycleTime true)) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [tideGateTests]
