import LeanTest
import ManyHands

open LeanTest

/-- Runs `action 0`, `action 1`, … in `workers` tasks, which all start at the same moment, and returns their results. -/
def together (workers : Nat) (action : Nat → IO α) : IO (List α) := do
  let start ← IO.Promise.new (α := Unit)
  let tasks ← (List.range workers).mapM fun worker => IO.asTask do
    IO.wait start.result!
    action worker
  start.resolve ()
  tasks.mapM fun task => do IO.ofExcept (← IO.wait task)

/-- Lets eight tasks claim one free row, `rounds` times over, and counts the rounds in which
    exactly one task got the row, and the peg bears its name. -/
def fairRounds (rounds : Nat) (claim : IO.Ref (Option String) → String → IO Bool) : IO Nat := do
  let mut fair := 0
  for _ in [0:rounds] do
    let peg ← IO.mkRef none
    let won ← together 8 fun worker => claim peg s!"searcher {worker}"
    let winners := (List.range 8).filter fun worker => won[worker]? == some true
    if winners.length == 1 && (← peg.get) == winners.head?.map (s!"searcher {·}") then
      fair := fair + 1
  return fair

def manyHandsTests : TestSuite :=
  (TestSuite.empty "ManyHands")
  |>.addTest "the stamp gives the next tag" (do
      return assertEqual 5 ((← do let stamp ← IO.mkRef 5; ManyHands.stampTag stamp))) (taskId := some 1)
  |>.addTest "the stamp moves on" (do
      return assertEqual 6 ((← do let stamp ← IO.mkRef 5; let _ ← ManyHands.stampTag stamp; stamp.get))) (taskId := some 1)
  |>.addTest "three tags in a row" (do
      return assertEqual ([41, 42, 43]) ((← do let stamp ← IO.mkRef 41; [(), (), ()].mapM fun _ => ManyHands.stampTag stamp))) (taskId := some 1)
  |>.addTest "two stamps" (do
      return assertEqual ((10, 70, 11)) ((← do let brass ← IO.mkRef 10; let iron ← IO.mkRef 70; let a ← ManyHands.stampTag brass; let b ← ManyHands.stampTag iron; let c ← ManyHands.stampTag brass; pure (a, b, c)))) (taskId := some 1)
  |>.addTest "eight tasks press one stamp" (do
      return assertEqual ((true, 40100)) ((← do let stamp ← IO.mkRef 100; let tags ← together 8 fun _ => (List.range 5000).mapM fun _ => ManyHands.stampTag stamp; pure (tags.flatten.mergeSort == List.range' 100 40000, ← stamp.get)))) (taskId := some 1)
  |>.addTest "a free row" (do
      return assertEqual true ((← do let peg ← IO.mkRef none; ManyHands.claim peg "Tobin"))) (taskId := some 2)
  |>.addTest "the peg of a claimed row" (do
      return assertEqual (some "Tobin") ((← do let peg ← IO.mkRef none; let _ ← ManyHands.claim peg "Tobin"; peg.get))) (taskId := some 2)
  |>.addTest "a row that is taken" (do
      return assertEqual false ((← do let peg ← IO.mkRef (some "Sefa"); ManyHands.claim peg "Brann"))) (taskId := some 2)
  |>.addTest "the peg of a taken row" (do
      return assertEqual (some "Sefa") ((← do let peg ← IO.mkRef (some "Sefa"); let _ ← ManyHands.claim peg "Brann"; peg.get))) (taskId := some 2)
  |>.addTest "a row that is claimed twice by the same name" (do
      return assertEqual ((true, false)) ((← do let peg ← IO.mkRef none; let first ← ManyHands.claim peg "Tobin"; let second ← ManyHands.claim peg "Tobin"; pure (first, second)))) (taskId := some 2)
  |>.addTest "eight tasks claim one row, three hundred times over" (do
      return assertEqual 300 ((← fairRounds 300 ManyHands.claim))) (taskId := some 2)
  |>.addTest "the first find" (do
      return assertEqual (some 7) ((← do let ledger ← pure (← Std.Mutex.new ({ nextTag := 7, lines := 5, entries := [] } : ManyHands.Ledger)); ManyHands.enter ledger "sextant"))) (taskId := some 3)
  |>.addTest "the ledger after one find" (do
      return assertEqual ((8, 4, [(7, "sextant")])) ((← do let ledger ← pure (← Std.Mutex.new ({ nextTag := 7, lines := 5, entries := [] } : ManyHands.Ledger)); let _ ← ManyHands.enter ledger "sextant"; pure ((fun (page : ManyHands.Ledger) => (page.nextTag, page.lines, page.entries)) (← ledger.atomically get))))) (taskId := some 3)
  |>.addTest "a find is added after the others" (do
      return assertEqual ((some 3, 4, 1, [(1, "lens"), (2, "dial"), (3, "key")])) ((← do let ledger ← pure (← Std.Mutex.new ({ nextTag := 3, lines := 2, entries := [(1, "lens"), (2, "dial")] } : ManyHands.Ledger)); let tag ← ManyHands.enter ledger "key"; pure (tag, (fun (page : ManyHands.Ledger) => (page.nextTag, page.lines, page.entries)) (← ledger.atomically get))))) (taskId := some 3)
  |>.addTest "a full ledger" (do
      return assertEqual ((none : Option Nat)) ((← do let ledger ← pure (← Std.Mutex.new ({ nextTag := 7, lines := 0, entries := [] } : ManyHands.Ledger)); ManyHands.enter ledger "sundial"))) (taskId := some 3)
  |>.addTest "a full ledger stays as it is" (do
      return assertEqual ((9, 0, [(8, "lens")])) ((← do let ledger ← pure (← Std.Mutex.new ({ nextTag := 9, lines := 0, entries := [(8, "lens")] } : ManyHands.Ledger)); let _ ← ManyHands.enter ledger "sundial"; pure ((fun (page : ManyHands.Ledger) => (page.nextTag, page.lines, page.entries)) (← ledger.atomically get))))) (taskId := some 3)
  |>.addTest "the last line" (do
      return assertEqual ((some 7, none, 8, 0, [(7, "sextant")])) ((← do let ledger ← pure (← Std.Mutex.new ({ nextTag := 7, lines := 1, entries := [] } : ManyHands.Ledger)); let first ← ManyHands.enter ledger "sextant"; let second ← ManyHands.enter ledger "sundial"; pure (first, second, (fun (page : ManyHands.Ledger) => (page.nextTag, page.lines, page.entries)) (← ledger.atomically get))))) (taskId := some 3)
  |>.addTest "eight tasks fill one ledger" (do
      return assertEqual ((true, true, 1001, 0)) ((← do let ledger ← pure (← Std.Mutex.new ({ nextTag := 1, lines := 1000, entries := [] } : ManyHands.Ledger)); let tags ← together 8 fun worker => (List.range 200).mapM fun find => ManyHands.enter ledger s!"find {worker}-{find}"; let page ← ledger.atomically get; pure ((tags.flatten.filterMap id).mergeSort == List.range' 1 1000, page.entries.map (·.1) == List.range' 1 1000, page.nextTag, page.lines)))) (taskId := some 3)
  |>.addTest "one member" (do
      return assertEqual ((3, 4, 6, [(1, "lens"), (2, "dial"), (3, "key")])) ((← do let ledger ← pure (← Std.Mutex.new ({ nextTag := 1, lines := 9, entries := [] } : ManyHands.Ledger)); let tagged ← ManyHands.workShift ledger [["lens", "dial", "key"]]; pure (tagged, (fun (page : ManyHands.Ledger) => (page.nextTag, page.lines, page.entries)) (← ledger.atomically get))))) (taskId := some 4)
  |>.addTest "nobody works" (do
      return assertEqual ((0, 1, 9, ([] : List (Nat × String)))) ((← do let ledger ← pure (← Std.Mutex.new ({ nextTag := 1, lines := 9, entries := [] } : ManyHands.Ledger)); let tagged ← ManyHands.workShift ledger []; pure (tagged, (fun (page : ManyHands.Ledger) => (page.nextTag, page.lines, page.entries)) (← ledger.atomically get))))) (taskId := some 4)
  |>.addTest "a member without finds" (do
      return assertEqual 1 ((← do let ledger ← pure (← Std.Mutex.new ({ nextTag := 5, lines := 9, entries := [] } : ManyHands.Ledger)); ManyHands.workShift ledger [[], ["lens"], []]))) (taskId := some 4)
  |>.addTest "a ledger that fills up" (do
      return assertEqual ((3, 4, 0, 3)) ((← do let ledger ← pure (← Std.Mutex.new ({ nextTag := 1, lines := 3, entries := [] } : ManyHands.Ledger)); let tagged ← ManyHands.workShift ledger [["lens", "dial"], ["key", "gear"], ["bell"]]; let page ← ledger.atomically get; pure (tagged, page.nextTag, page.lines, page.entries.length)))) (taskId := some 4)
  |>.addTest "a shift with a full ledger" (do
      return assertEqual 0 ((← do let ledger ← pure (← Std.Mutex.new ({ nextTag := 1, lines := 0, entries := [] } : ManyHands.Ledger)); ManyHands.workShift ledger [["lens", "dial"], ["key"]]))) (taskId := some 4)
  |>.addTest "four members with a hundred finds each" (do
      return assertEqual ((400, true, true, 600)) ((← do let ledger ← pure (← Std.Mutex.new ({ nextTag := 1, lines := 1000, entries := [] } : ManyHands.Ledger)); let tagged ← ManyHands.workShift ledger ((List.range 4).map fun member => (List.range 100).map fun find => s!"{member}-{find}"); let page ← ledger.atomically get; let inOrder := (List.range 4).all fun member => (page.entries.map (·.2)).filter (·.startsWith s!"{member}-") == (List.range 100).map fun find => s!"{member}-{find}"; pure (tagged, page.entries.map (·.1) == List.range' 1 400, inOrder, page.lines)))) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [manyHandsTests]
