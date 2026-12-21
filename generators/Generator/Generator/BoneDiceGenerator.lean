import Lean.Data.Json
import Std
import Helper

open Lean
open Std
open Helper

namespace BoneDiceGenerator

/-- The keys of each function's `input`, in the order of the function's parameters. -/
def argOrder : String → List String
  | _ => []

def genIntro (exercise : String) : String :=
  conceptIntroWith exercise "/-- Rolls `count` dice with eight faces, one after another, as the instructions describe. -/\ndef expectedRolls : Nat → StdGen → List Nat × StdGen\n  | 0, gen => ([], gen)\n  | count + 1, gen =>\n    let (roll, gen) := randNat gen 1 8\n    let (rolls, gen) := expectedRolls count gen\n    (roll :: rolls, gen)\n"

def genTestCase (exercise : String) (case : TreeMap.Raw String Json) : String :=
  conceptTestCase exercise case argOrder

def genEnd (exercise : String) : String :=
  conceptEnd exercise

end BoneDiceGenerator
