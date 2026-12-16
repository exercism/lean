import Lean.Data.Json
import Std
import Helper

open Lean
open Std
open Helper

namespace ForeignCoinsGenerator

/-- The keys of each function's `input`, in the order of the function's parameters. -/
def argOrder : String → List String
  | "balanceAfter" => ["balance", "earned", "spent"]
  | "canAfford" => ["jar", "price"]
  | "debt" => ["balance"]
  | _ => []

def genIntro (exercise : String) : String :=
  conceptIntro exercise

def genTestCase (exercise : String) (case : TreeMap.Raw String Json) : String :=
  conceptTestCase exercise case argOrder

def genEnd (exercise : String) : String :=
  conceptEnd exercise

end ForeignCoinsGenerator
