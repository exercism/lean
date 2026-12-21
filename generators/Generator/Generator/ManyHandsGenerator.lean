import Lean.Data.Json
import Std
import Helper

open Lean
open Std
open Helper

namespace ManyHandsGenerator

/-- The keys of each function's `input`, in the order of the function's parameters. -/
def argOrder : String → List String
  | _ => []

def genIntro (exercise : String) : String :=
  conceptIntroWith exercise "/-- Runs `action 0`, `action 1`, … in `workers` tasks, which all start at the same moment, and returns their results. -/\ndef together (workers : Nat) (action : Nat → IO α) : IO (List α) := do\n  let start ← IO.Promise.new (α := Unit)\n  let tasks ← (List.range workers).mapM fun worker => IO.asTask do\n    IO.wait start.result!\n    action worker\n  start.resolve ()\n  tasks.mapM fun task => do IO.ofExcept (← IO.wait task)\n\n/-- Lets eight tasks claim one free row, `rounds` times over, and counts the rounds in which\n    exactly one task got the row, and the peg bears its name. -/\ndef fairRounds (rounds : Nat) (claim : IO.Ref (Option String) → String → IO Bool) : IO Nat := do\n  let mut fair := 0\n  for _ in [0:rounds] do\n    let peg ← IO.mkRef none\n    let won ← together 8 fun worker => claim peg s!\"searcher {worker}\"\n    let winners := (List.range 8).filter fun worker => won[worker]? == some true\n    if winners.length == 1 && (← peg.get) == winners.head?.map (s!\"searcher {·}\") then\n      fair := fair + 1\n  return fair\n"

def genTestCase (exercise : String) (case : TreeMap.Raw String Json) : String :=
  conceptTestCase exercise case argOrder

def genEnd (exercise : String) : String :=
  conceptEnd exercise

end ManyHandsGenerator
