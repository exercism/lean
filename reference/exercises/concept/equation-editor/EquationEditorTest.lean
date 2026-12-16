import LeanTest
import EquationEditor

open LeanTest

def equationEditorTests : TestSuite :=
  (TestSuite.empty "EquationEditor")
  |>.addTest "the given double is unchanged" (do
      return assertEqual 8 (EquationEditor.double 4)) (taskId := some 1)
  |>.addTest "writing x + x as 2 * x" (do
      return assertEqual true ((fun (_ : ∀ n, EquationEditor.double n = 2 * n) => true) EquationEditor.double_eq)) (taskId := some 1)
  |>.addTest "the given count is unchanged" (do
      return assertEqual 3 (EquationEditor.count [1, 2, 3])) (taskId := some 2)
  |>.addTest "doubling on the keypad" (do
      return assertEqual true ((fun (_ : ∀ n, n < 5 → EquationEditor.double n < 10 ∧ EquationEditor.count [n, EquationEditor.double n] = 2) => true) EquationEditor.keypad)) (taskId := some 2)
  |>.addTest "the given View.next is unchanged" (do
      return assertEqual ([EquationEditor.View.steps, EquationEditor.View.graph, EquationEditor.View.formula]) ([EquationEditor.View.formula.next, EquationEditor.View.steps.next, EquationEditor.View.graph.next])) (taskId := some 3)
  |>.addTest "three presses come back" (do
      return assertEqual true ((fun (_ : ∀ v : EquationEditor.View, v.next.next.next = v) => true) EquationEditor.next_three)) (taskId := some 3)
  |>.addTest "counting joined sums" (do
      return assertEqual true ((fun (_ : ∀ {α : Type} (xs ys : List α), EquationEditor.count (xs ++ ys) = EquationEditor.count xs + EquationEditor.count ys) => true) @EquationEditor.count_append)) (taskId := some 4)
  |>.addTest "a sum added to itself" (do
      return assertEqual true ((fun (_ : ∀ {α : Type} (xs : List α), EquationEditor.count (xs ++ xs) = EquationEditor.count xs + EquationEditor.count xs) => true) @EquationEditor.count_twice)) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [equationEditorTests]
