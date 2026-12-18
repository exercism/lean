import Lean.Data.Json
import Std
import Helper

open Lean
open Std
open Helper

namespace SpellBookGenerator

/-- The keys of each function's `input`, in the order of the function's parameters. -/
def argOrder : String → List String
  | _ => []

/-- Task 3's limit is a compile-time error, so it is checked before the tests: the file only compiles if `repeat!` rejects `6` with the right message. -/
def prelude : String := "/-- error: too much magic -/
#guard_msgs in
example : String := repeat! 6 \"a\"
"

def genIntro (exercise : String) : String :=
  conceptIntroWith exercise prelude

def genTestCase (exercise : String) (case : TreeMap.Raw String Json) : String :=
  conceptTestCase exercise case argOrder

def genEnd (exercise : String) : String :=
  conceptEnd exercise

end SpellBookGenerator
