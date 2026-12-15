import Lean.Data.Json
import Std
import Helper

open Lean
open Std
open Helper

namespace MarathonTrainingGenerator

/-- The keys of each function's `input`, in the order of the function's parameters. -/
def argOrder : String → List String
  | "firstWeekDistance" => ["runs"]
  | "weeksToGoal" => ["start", "increase", "goal"]
  | "firstLongRun" => ["runs", "threshold"]
  | "trainingPlan" => ["start", "weeks"]
  | _ => []

def genIntro (exercise : String) : String :=
  conceptIntro exercise

def genTestCase (exercise : String) (case : TreeMap.Raw String Json) : String :=
  conceptTestCase exercise case argOrder

def genEnd (exercise : String) : String :=
  conceptEnd exercise

end MarathonTrainingGenerator
