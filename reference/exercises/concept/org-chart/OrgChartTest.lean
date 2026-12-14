import LeanTest
import OrgChart

open LeanTest

def orgChartTests : TestSuite :=
  (TestSuite.empty "OrgChart")
  |>.addTest "the example company" (do
      return assertEqual 4 (OrgChart.headcount (OrgChart.Team.person "Ada" 9000 (.person "Bo" 5000 (.person "Cy" 3000 .nobody .nobody) .nobody) (.person "Di" 5500 .nobody .nobody)))) (taskId := some 1)
  |>.addTest "nobody" (do
      return assertEqual 0 (OrgChart.headcount (OrgChart.Team.nobody))) (taskId := some 1)
  |>.addTest "a single person" (do
      return assertEqual 1 (OrgChart.headcount (OrgChart.Team.person "Ada" 9000 .nobody .nobody))) (taskId := some 1)
  |>.addTest "the example company" (do
      return assertEqual 3 (OrgChart.levels (OrgChart.Team.person "Ada" 9000 (.person "Bo" 5000 (.person "Cy" 3000 .nobody .nobody) .nobody) (.person "Di" 5500 .nobody .nobody)))) (taskId := some 2)
  |>.addTest "a single person" (do
      return assertEqual 1 (OrgChart.levels (OrgChart.Team.person "Ada" 9000 .nobody .nobody))) (taskId := some 2)
  |>.addTest "nobody" (do
      return assertEqual 0 (OrgChart.levels (OrgChart.Team.nobody))) (taskId := some 2)
  |>.addTest "the longest path is on the right" (do
      return assertEqual 4 (OrgChart.levels (OrgChart.Team.person "Ada" 9000 .nobody (.person "Di" 5500 .nobody (.person "Eve" 4000 .nobody (.person "Flo" 2500 .nobody .nobody)))))) (taskId := some 2)
  |>.addTest "the example company" (do
      return assertEqual 22500 (OrgChart.payroll (OrgChart.Team.person "Ada" 9000 (.person "Bo" 5000 (.person "Cy" 3000 .nobody .nobody) .nobody) (.person "Di" 5500 .nobody .nobody)))) (taskId := some 3)
  |>.addTest "nobody" (do
      return assertEqual 0 (OrgChart.payroll (OrgChart.Team.nobody))) (taskId := some 3)
  |>.addTest "a single person" (do
      return assertEqual 9000 (OrgChart.payroll (OrgChart.Team.person "Ada" 9000 .nobody .nobody))) (taskId := some 3)
  |>.addTest "the example company" (do
      return assertEqual ["Ada", "Bo", "Cy", "Di"] (OrgChart.names (OrgChart.Team.person "Ada" 9000 (.person "Bo" 5000 (.person "Cy" 3000 .nobody .nobody) .nobody) (.person "Di" 5500 .nobody .nobody)))) (taskId := some 4)
  |>.addTest "nobody" (do
      return assertEqual (([] : List String)) (OrgChart.names (OrgChart.Team.nobody))) (taskId := some 4)
  |>.addTest "the left team comes first" (do
      return assertEqual ["Ada", "Bo", "Di", "Eve", "Flo"] (OrgChart.names (OrgChart.Team.person "Ada" 9000 (.person "Bo" 5000 .nobody .nobody) (.person "Di" 5500 (.person "Eve" 4000 .nobody .nobody) (.person "Flo" 2500 .nobody .nobody))))) (taskId := some 4)
  |>.addTest "two people" (do
      return assertEqual (OrgChart.Team.person "Ada" 9100 .nobody (.person "Di" 5600 .nobody .nobody)) (OrgChart.giveRaise 100 (OrgChart.Team.person "Ada" 9000 .nobody (.person "Di" 5500 .nobody .nobody)))) (taskId := some 5)
  |>.addTest "nobody" (do
      return assertEqual (OrgChart.Team.nobody) (OrgChart.giveRaise 100 (OrgChart.Team.nobody))) (taskId := some 5)
  |>.addTest "the example company" (do
      return assertEqual (OrgChart.Team.person "Ada" 9500 (.person "Bo" 5500 (.person "Cy" 3500 .nobody .nobody) .nobody) (.person "Di" 6000 .nobody .nobody)) (OrgChart.giveRaise 500 (OrgChart.Team.person "Ada" 9000 (.person "Bo" 5000 (.person "Cy" 3000 .nobody .nobody) .nobody) (.person "Di" 5500 .nobody .nobody)))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [orgChartTests]
