import Lean.Data.Json
import Std
import Helper

open Lean
open Std
open Helper

namespace BrassReckonerGenerator

/-- The keys of each function's `input`, in the order of the function's parameters. -/
def argOrder : String → List String
  | "increment" => ["r"]
  | "addWithCarry" => ["a", "b"]
  | "toSigned" => ["r"]
  | "drawer" => ["high", "low"]
  | "countdown" => ["reading", "ticks"]
  | _ => []

def genIntro (exercise : String) : String :=
  conceptIntro exercise

def genTestCase (exercise : String) (case : TreeMap.Raw String Json) : String :=
  conceptTestCase exercise case argOrder

def genEnd (exercise : String) : String :=
  conceptEnd exercise

end BrassReckonerGenerator
