import Lean.Data.Json
import Std
import Helper

open Lean
open Std
open Helper

namespace RiddleGuardianGenerator

/-- The keys of each function's `input`, in the order of the function's parameters. -/
def argOrder : String → List String
  | "checkAnswer" => ["expected", "answer"]
  | _ => []

def genIntro (exercise : String) : String :=
  conceptIntroWith exercise "/-- Runs `action` with `input` as the standard input, and returns what it printed and its result. -/\ndef runWith (input : String) (action : IO α) : IO (String × α) := do\n  let buffer ← IO.mkRef { data := input.toUTF8 }\n  IO.FS.withIsolatedStreams (IO.withStdin (IO.FS.Stream.ofBuffer buffer) action)\n"

def genTestCase (exercise : String) (case : TreeMap.Raw String Json) : String :=
  conceptTestCase exercise case argOrder

def genEnd (exercise : String) : String :=
  conceptEnd exercise

end RiddleGuardianGenerator
