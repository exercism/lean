import LeanTest
import AssemblyLine

open LeanTest

def assemblyLineTests : TestSuite :=
  (TestSuite.empty "AssemblyLine")
  |>.addTest "polishing and painting a part" (do
      return assertEqual 70 (AssemblyLine.polishAndPaint 4)) (taskId := some 1)
  |>.addTest "polishing and painting part zero" (do
      return assertEqual 30 (AssemblyLine.polishAndPaint 0)) (taskId := some 1)
  |>.addTest "polishing and painting a larger part" (do
      return assertEqual 200 (AssemblyLine.polishAndPaint 17)) (taskId := some 1)
  |>.addTest "the full line on a part" (do
      return assertEqual 111 (AssemblyLine.fullLine 4)) (taskId := some 2)
  |>.addTest "the full line on part zero" (do
      return assertEqual 31 (AssemblyLine.fullLine 0)) (taskId := some 2)
  |>.addTest "the full line on a larger part" (do
      return assertEqual 271 (AssemblyLine.fullLine 12)) (taskId := some 2)
  |>.addTest "an extra station that adds" (do
      return assertEqual 116 (AssemblyLine.customLine (· + 5) 4)) (taskId := some 3)
  |>.addTest "an extra station that doubles" (do
      return assertEqual 61 (AssemblyLine.customLine (· * 2) 0)) (taskId := some 3)
  |>.addTest "an extra station that does nothing" (do
      return assertEqual 111 (AssemblyLine.customLine (fun p => p) 4)) (taskId := some 3)
  |>.addTest "an accepted part" (do
      return assertEqual true (AssemblyLine.passesInspection 4)) (taskId := some 4)
  |>.addTest "a rejected part" (do
      return assertEqual false (AssemblyLine.passesInspection 5)) (taskId := some 4)
  |>.addTest "part zero is rejected" (do
      return assertEqual false (AssemblyLine.passesInspection 0)) (taskId := some 4)
  |>.addTest "another accepted part" (do
      return assertEqual true (AssemblyLine.passesInspection 1)) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [assemblyLineTests]
