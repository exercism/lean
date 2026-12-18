import Lean.Data.Json
import Std
import Helper

open Lean
open Std
open Helper

namespace CountingHouseGenerator

/-- The keys of each function's `input`, in the order of the function's parameters. -/
def argOrder : String → List String
  | "checkAmount" => ["amount"]
  | "withdraw" => ["balance", "amount"]
  | "describe" => ["result"]
  | "withdrawOrKeep" => ["balance", "amount"]
  | _ => []

def genIntro (exercise : String) : String :=
  conceptIntroWith exercise "instance [BEq ε] [BEq α] : BEq (Except ε α) where\n  beq\n    | .ok a, .ok b => a == b\n    | .error a, .error b => a == b\n    | _, _ => false\n"

def genTestCase (exercise : String) (case : TreeMap.Raw String Json) : String :=
  conceptTestCase exercise case argOrder

def genEnd (exercise : String) : String :=
  conceptEnd exercise

end CountingHouseGenerator
