import Lean.Data.Json
import Std
import Helper

open Lean
open Std
open Helper

namespace VaultDoorGenerator

/-- The keys of each function's `input`, in the order of the function's parameters. -/
def argOrder : String → List String
  | "validateCode" => ["input"]
  | _ => []

def genIntro (exercise : String) : String :=
  conceptIntroWith exercise "instance [BEq ε] [BEq α] : BEq (Except ε α) where\n  beq\n    | .ok a, .ok b => a == b\n    | .error a, .error b => a == b\n    | _, _ => false\n\n/-- Runs `action` with `input` as the standard input, and returns what it printed and its result. -/\ndef runWith (input : String) (action : IO α) : IO (String × α) := do\n  let buffer ← IO.mkRef { data := input.toUTF8 }\n  IO.FS.withIsolatedStreams (IO.withStdin (IO.FS.Stream.ofBuffer buffer) action)\n\n/-- Runs `action`, and returns its result, or the message of its error. -/\ndef outcome (action : IO α) : IO (Except String α) := do\n  try return .ok (← action) catch e => return .error (toString e)\n"

def genTestCase (exercise : String) (case : TreeMap.Raw String Json) : String :=
  conceptTestCase exercise case argOrder

def genEnd (exercise : String) : String :=
  conceptEnd exercise

end VaultDoorGenerator
