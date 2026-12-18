import Lean.Data.Json
import Std
import Helper

open Lean
open Std
open Helper

namespace TideGateGenerator

/-- The keys of each function's `input`, in the order of the function's parameters. -/
def argOrder : String → List String
  | "next" => ["lantern"]
  | "canPass" => ["lantern", "hasToken"]
  | "duration" => ["lantern", "isStorm"]
  | "cycleTime" => ["isStorm"]
  | _ => []

def genIntro (exercise : String) : String :=
  conceptIntro exercise

def genTestCase (exercise : String) (case : TreeMap.Raw String Json) : String :=
  conceptTestCase exercise case argOrder

def genEnd (exercise : String) : String :=
  conceptEnd exercise

end TideGateGenerator
