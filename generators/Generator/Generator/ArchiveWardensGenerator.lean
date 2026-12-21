import Lean.Data.Json
import Std
import Helper

open Lean
open Std
open Helper

namespace ArchiveWardensGenerator

/-- The keys of each function's `input`, in the order of the function's parameters. -/
def argOrder : String → List String
  | _ => []

def genIntro (exercise : String) : String :=
  conceptIntroWith exercise "/-- A guard that the exercise file does not know. -/\nstructure Hound where\n  name : String\n  teeth : Nat\n\ninstance : ArchiveWardens.Guard Hound where\n  frame hound := { name := hound.name }\n  duty hound := s!\"shows {hound.teeth} teeth\"\n  strength hound := hound.teeth\n"

def genTestCase (exercise : String) (case : TreeMap.Raw String Json) : String :=
  conceptTestCase exercise case argOrder

def genEnd (exercise : String) : String :=
  conceptEnd exercise

end ArchiveWardensGenerator
