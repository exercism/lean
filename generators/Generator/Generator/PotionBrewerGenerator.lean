import Lean.Data.Json
import Std
import Helper

open Lean
open Std
open Helper

namespace PotionBrewerGenerator

/-- The keys of each function's `input`, in the order of the function's parameters. -/
def argOrder : String → List String
  | "applyTwice" => ["effect", "potency"]
  | "boost" => ["amount", "potency"]
  | "brew" => ["first", "second", "potency"]
  | "stabilize" => ["limit", "effect", "potency"]
  | _ => []

def genIntro (exercise : String) : String :=
  conceptIntro exercise

def genTestCase (exercise : String) (case : TreeMap.Raw String Json) : String :=
  conceptTestCase exercise case argOrder

def genEnd (exercise : String) : String :=
  conceptEnd exercise

end PotionBrewerGenerator
