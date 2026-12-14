import LeanTest
import EquationEditor

open LeanTest

def equationEditorTests : TestSuite :=
  (TestSuite.empty "EquationEditor")
  |>.addTest "double is times two" (do
      return assertEqual true ((fun (_ : ∀ n, EquationEditor.double n = 2 * n) => true) EquationEditor.double_eq)) (taskId := some 1)
  |>.addTest "double keeps numbers positive" (do
      return assertEqual true ((fun (_ : ∀ n, n > 0 → EquationEditor.double n > 0) => true) EquationEditor.double_pos)) (taskId := some 2)
  |>.addTest "small numbers stay small" (do
      return assertEqual true ((fun (_ : ∀ n, n < 5 → n < 10 ∧ EquationEditor.double n < 10) => true) EquationEditor.small_double)) (taskId := some 3)
  |>.addTest "three steps come back" (do
      return assertEqual true ((fun (_ : ∀ l : EquationEditor.Light, l.next.next.next = l) => true) EquationEditor.next_three)) (taskId := some 4)
  |>.addTest "counting joined lists" (do
      return assertEqual true ((fun (_ : ∀ (xs ys : List Nat), EquationEditor.count (xs ++ ys) = EquationEditor.count xs + EquationEditor.count ys) => true) EquationEditor.count_append)) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [equationEditorTests]
