import LeanTest
import SpellBook

open LeanTest

/-- Expands every macro in `stx`, down to its innermost terms. -/
private partial def expandAll (stx : Lean.Syntax) : Lean.MacroM Lean.Syntax := do
  match (← Lean.Macro.expandMacro? stx) with
  | some expanded => expandAll expanded
  | none =>
    match stx with
    | .node info kind args => return .node info kind (← args.mapM expandAll)
    | _ => return stx

/-- Stands for the message of the error that expanding `t` reports, or for `""` when there is none. -/
macro "expansionError! " "(" t:term ")" : term => do
  try
    let _ ← expandAll t
    `("")
  catch
    | .error _ message => `($(Lean.quote message))
    | _ => `("")

def spellBookTests : TestSuite :=
  (TestSuite.empty "SpellBook")
  |>.addTest "a short spell" (do
      return assertEqual "abraabra" (twice! "abra")) (taskId := some 1)
  |>.addTest "an expression in parentheses" (do
      return assertEqual "ka-ka-" (twice! ("ka" ++ "-"))) (taskId := some 1)
  |>.addTest "an empty spell" (do
      return assertEqual "" (twice! "")) (taskId := some 1)
  |>.addTest "three spells" (do
      return assertEqual "fire! ice! wind!" (chant["fire", "ice", "wind"])) (taskId := some 2)
  |>.addTest "no spells" (do
      return assertEqual "" (chant[])) (taskId := some 2)
  |>.addTest "one spell" (do
      return assertEqual "lumos!" (chant["lumos"])) (taskId := some 2)
  |>.addTest "spells that are expressions" (do
      return assertEqual "haha! hop!" (chant[twice! "ha", "ho" ++ "p"])) (taskId := some 2)
  |>.addTest "three times" (do
      return assertEqual "hohoho" (repeat! 3 "ho")) (taskId := some 3)
  |>.addTest "zero times" (do
      return assertEqual "" (repeat! 0 "ho")) (taskId := some 3)
  |>.addTest "the most magic" (do
      return assertEqual "aaaaa" (repeat! 5 "a")) (taskId := some 3)
  |>.addTest "more than five repetitions are an error" (do
      return assertEqual "too much magic" (expansionError! (repeat! 6 "a"))) (taskId := some 3)
  |>.addTest "the condition is false" (do
      return assertEqual "cast" (unless! 1 > 2 then "cast" else "wait")) (taskId := some 4)
  |>.addTest "the condition is true" (do
      return assertEqual "wait" (unless! 2 > 1 then "cast" else "wait")) (taskId := some 4)
  |>.addTest "guarded spells that are expressions" (do
      return assertEqual "gogo" (unless! "ab".length == 3 then twice! "go" else chant["stop"])) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [spellBookTests]
