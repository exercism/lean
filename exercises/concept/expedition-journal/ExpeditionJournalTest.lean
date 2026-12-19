import LeanTest
import ExpeditionJournal

open LeanTest

def expeditionJournalTests : TestSuite :=
  (TestSuite.empty "ExpeditionJournal")
  |>.addTest "a number" (do
      return assertEqual (({ value := 7, log := [] } : ExpeditionJournal.Logged Nat)) (ExpeditionJournal.Logged.pure ((7 : Nat)))) (taskId := some 1)
  |>.addTest "a string" (do
      return assertEqual (({ value := "hello", log := [] } : ExpeditionJournal.Logged String)) (ExpeditionJournal.Logged.pure "hello")) (taskId := some 1)
  |>.addTest "the logs are joined in order" (do
      return assertEqual (({ value := 6, log := ["start", "doubled"] } : ExpeditionJournal.Logged Nat)) (ExpeditionJournal.Logged.bind (({ value := 3, log := ["start"] } : ExpeditionJournal.Logged Nat)) (fun (n : Nat) => ({ value := n * 2, log := ["doubled"] } : ExpeditionJournal.Logged Nat)))) (taskId := some 1)
  |>.addTest "the type of the value can change" (do
      return assertEqual (({ value := "42", log := ["a", "b", "shown", "again"] } : ExpeditionJournal.Logged String)) (ExpeditionJournal.Logged.bind (({ value := 42, log := ["a", "b"] } : ExpeditionJournal.Logged Nat)) (fun (n : Nat) => ({ value := toString n, log := ["shown", "again"] } : ExpeditionJournal.Logged String)))) (taskId := some 1)
  |>.addTest "empty logs" (do
      return assertEqual (({ value := 2, log := [] } : ExpeditionJournal.Logged Nat)) (ExpeditionJournal.Logged.bind (({ value := 1, log := [] } : ExpeditionJournal.Logged Nat)) (fun (n : Nat) => (ExpeditionJournal.Logged.pure (n + 1) : ExpeditionJournal.Logged Nat)))) (taskId := some 1)
  |>.addTest "pure in a do block" (do
      return assertEqual (({ value := 3, log := [] } : ExpeditionJournal.Logged Nat)) ((do let x ← (pure 2 : ExpeditionJournal.Logged Nat); return x + 1 : ExpeditionJournal.Logged Nat))) (taskId := some 1)
  |>.addTest "bind in a do block" (do
      return assertEqual (({ value := 16, log := ["five", "tripled"] } : ExpeditionJournal.Logged Nat)) ((do let x ← ({ value := 5, log := ["five"] } : ExpeditionJournal.Logged Nat); let y ← ({ value := x * 3, log := ["tripled"] } : ExpeditionJournal.Logged Nat); return y + 1 : ExpeditionJournal.Logged Nat))) (taskId := some 1)
  |>.addTest "a step" (do
      return assertEqual (({ value := (), log := ["lamps lit"] } : ExpeditionJournal.Logged Unit)) (ExpeditionJournal.logStep "lamps lit")) (taskId := some 2)
  |>.addTest "another step" (do
      return assertEqual (({ value := (), log := ["ropes tied"] } : ExpeditionJournal.Logged Unit)) (ExpeditionJournal.logStep "ropes tied")) (taskId := some 2)
  |>.addTest "steps in a do block" (do
      return assertEqual (({ value := 1, log := ["a", "b"] } : ExpeditionJournal.Logged Nat)) ((do ExpeditionJournal.logStep "a"; ExpeditionJournal.logStep "b"; return 1 : ExpeditionJournal.Logged Nat))) (taskId := some 2)
  |>.addTest "ready" (do
      return assertEqual (({ value := true, log := ["rope: 1200", "load: 48/50", "ready"] } : ExpeditionJournal.Logged Bool)) (ExpeditionJournal.descentCheck 1200 48 50)) (taskId := some 3)
  |>.addTest "not enough rope" (do
      return assertEqual (({ value := false, log := ["rope: 800", "load: 48/50", "not ready"] } : ExpeditionJournal.Logged Bool)) (ExpeditionJournal.descentCheck 800 48 50)) (taskId := some 3)
  |>.addTest "too much load" (do
      return assertEqual (({ value := false, log := ["rope: 5000", "load: 51/50", "not ready"] } : ExpeditionJournal.Logged Bool)) (ExpeditionJournal.descentCheck 5000 51 50)) (taskId := some 3)
  |>.addTest "exactly enough" (do
      return assertEqual (({ value := true, log := ["rope: 1000", "load: 50/50", "ready"] } : ExpeditionJournal.Logged Bool)) (ExpeditionJournal.descentCheck 1000 50 50)) (taskId := some 3)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [expeditionJournalTests]
