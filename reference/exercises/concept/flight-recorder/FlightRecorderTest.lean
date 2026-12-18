import LeanTest
import FlightRecorder

open LeanTest

def flightRecorderTests : TestSuite :=
  (TestSuite.empty "FlightRecorder")
  |>.addTest "a number" (do
      return assertEqual (({ value := 7, log := [] } : FlightRecorder.Logged Nat)) (FlightRecorder.Logged.pure ((7 : Nat)))) (taskId := some 1)
  |>.addTest "a string" (do
      return assertEqual (({ value := "hello", log := [] } : FlightRecorder.Logged String)) (FlightRecorder.Logged.pure "hello")) (taskId := some 1)
  |>.addTest "the logs are joined in order" (do
      return assertEqual (({ value := 6, log := ["start", "doubled"] } : FlightRecorder.Logged Nat)) (FlightRecorder.Logged.bind (({ value := 3, log := ["start"] } : FlightRecorder.Logged Nat)) (fun (n : Nat) => ({ value := n * 2, log := ["doubled"] } : FlightRecorder.Logged Nat)))) (taskId := some 1)
  |>.addTest "the type of the value can change" (do
      return assertEqual (({ value := "42", log := ["a", "b", "shown", "again"] } : FlightRecorder.Logged String)) (FlightRecorder.Logged.bind (({ value := 42, log := ["a", "b"] } : FlightRecorder.Logged Nat)) (fun (n : Nat) => ({ value := toString n, log := ["shown", "again"] } : FlightRecorder.Logged String)))) (taskId := some 1)
  |>.addTest "empty logs" (do
      return assertEqual (({ value := 2, log := [] } : FlightRecorder.Logged Nat)) (FlightRecorder.Logged.bind (({ value := 1, log := [] } : FlightRecorder.Logged Nat)) (fun (n : Nat) => (FlightRecorder.Logged.pure (n + 1) : FlightRecorder.Logged Nat)))) (taskId := some 1)
  |>.addTest "pure in a do block" (do
      return assertEqual (({ value := 3, log := [] } : FlightRecorder.Logged Nat)) ((do let x ← (pure 2 : FlightRecorder.Logged Nat); return x + 1 : FlightRecorder.Logged Nat))) (taskId := some 2)
  |>.addTest "bind in a do block" (do
      return assertEqual (({ value := 16, log := ["five", "tripled"] } : FlightRecorder.Logged Nat)) ((do let x ← ({ value := 5, log := ["five"] } : FlightRecorder.Logged Nat); let y ← ({ value := x * 3, log := ["tripled"] } : FlightRecorder.Logged Nat); return y + 1 : FlightRecorder.Logged Nat))) (taskId := some 2)
  |>.addTest "a step" (do
      return assertEqual (({ value := (), log := ["engines on"] } : FlightRecorder.Logged Unit)) (FlightRecorder.logStep "engines on")) (taskId := some 3)
  |>.addTest "another step" (do
      return assertEqual (({ value := (), log := ["doors closed"] } : FlightRecorder.Logged Unit)) (FlightRecorder.logStep "doors closed")) (taskId := some 3)
  |>.addTest "steps in a do block" (do
      return assertEqual (({ value := 1, log := ["a", "b"] } : FlightRecorder.Logged Nat)) ((do FlightRecorder.logStep "a"; FlightRecorder.logStep "b"; return 1 : FlightRecorder.Logged Nat))) (taskId := some 3)
  |>.addTest "ready" (do
      return assertEqual (({ value := true, log := ["fuel: 1200", "passengers: 48/50", "ready"] } : FlightRecorder.Logged Bool)) (FlightRecorder.flightCheck 1200 48 50)) (taskId := some 4)
  |>.addTest "not enough fuel" (do
      return assertEqual (({ value := false, log := ["fuel: 800", "passengers: 48/50", "not ready"] } : FlightRecorder.Logged Bool)) (FlightRecorder.flightCheck 800 48 50)) (taskId := some 4)
  |>.addTest "too many passengers" (do
      return assertEqual (({ value := false, log := ["fuel: 5000", "passengers: 51/50", "not ready"] } : FlightRecorder.Logged Bool)) (FlightRecorder.flightCheck 5000 51 50)) (taskId := some 4)
  |>.addTest "exactly enough" (do
      return assertEqual (({ value := true, log := ["fuel: 1000", "passengers: 50/50", "ready"] } : FlightRecorder.Logged Bool)) (FlightRecorder.flightCheck 1000 50 50)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [flightRecorderTests]
