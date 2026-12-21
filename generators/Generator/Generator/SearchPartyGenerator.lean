import Lean.Data.Json
import Std
import Helper

open Lean
open Std
open Helper

namespace SearchPartyGenerator

/-- The keys of each function's `input`, in the order of the function's parameters. -/
def argOrder : String → List String
  | _ => []

def genIntro (exercise : String) : String :=
  conceptIntroWith exercise "/-- Runs `test` with a whistle: a promise that the test resolves.\n    If the whistle is still silent after a second, it is resolved with `late`,\n    so that a solution that waits too early fails its test, and does not wait forever. -/\ndef withWhistle [Nonempty α] (late : α) (test : IO.Promise α → IO β) : IO β := do\n  let whistle ← IO.Promise.new\n  let watchdog ← IO.asTask do\n    for _ in [0:100] do\n      if ← IO.checkCanceled then return\n      IO.sleep 10\n    whistle.resolve late\n  let result ← test whistle\n  IO.cancel watchdog\n  return result\n"

def genTestCase (exercise : String) (case : TreeMap.Raw String Json) : String :=
  conceptTestCase exercise case argOrder

def genEnd (exercise : String) : String :=
  conceptEnd exercise

end SearchPartyGenerator
