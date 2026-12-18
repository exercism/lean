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

/-- Task 3's limit is a compile-time error, which would stop the whole test file.
`expansionError!` turns it into a value that a test can compare: it expands a term completely,
and stands for the message of the error, or for `\"\"` when there is none. -/
def prelude : String := "/-- Expands every macro in `stx`, down to its innermost terms. -/
private partial def expandAll (stx : Lean.Syntax) : Lean.MacroM Lean.Syntax := do
  match (← Lean.Macro.expandMacro? stx) with
  | some expanded => expandAll expanded
  | none =>
    match stx with
    | .node info kind args => return .node info kind (← args.mapM expandAll)
    | _ => return stx

/-- Stands for the message of the error that expanding `t` reports, or for `\"\"` when there is none. -/
macro \"expansionError! \" \"(\" t:term \")\" : term => do
  try
    let _ ← expandAll t
    `(\"\")
  catch
    | .error _ message => `($(Lean.quote message))
    | _ => `(\"\")
"

def genIntro (exercise : String) : String :=
  conceptIntroWith exercise prelude

def genTestCase (exercise : String) (case : TreeMap.Raw String Json) : String :=
  conceptTestCase exercise case argOrder

def genEnd (exercise : String) : String :=
  conceptEnd exercise

end SpellBookGenerator
