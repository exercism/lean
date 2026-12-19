import LeanTest
import StarChart

open LeanTest

def starChartTests : TestSuite :=
  (TestSuite.empty "StarChart")
  |>.addTest "moving right and down" (do
      return assertEqual ((3, 2)) (StarChart.moveBy ((2, 3)) 1 (-1))) (taskId := some 1)
  |>.addTest "moving from the origin" (do
      return assertEqual ((-4, 5)) (StarChart.moveBy ((0, 0)) (-4) 5)) (taskId := some 1)
  |>.addTest "not moving" (do
      return assertEqual ((-7, 8)) (StarChart.moveBy ((-7, 8)) 0 0)) (taskId := some 1)
  |>.addTest "a 3-4-5 triangle" (do
      return assertEqual 25 (StarChart.distanceSquared ((0, 0)) ((3, 4)))) (taskId := some 2)
  |>.addTest "negative coordinates" (do
      return assertEqual 5 (StarChart.distanceSquared ((1, 1)) ((-1, 2)))) (taskId := some 2)
  |>.addTest "the same position" (do
      return assertEqual 0 (StarChart.distanceSquared ((-2, 6)) ((-2, 6)))) (taskId := some 2)
  |>.addTest "the origin" (do
      return assertEqual "origin" (StarChart.axisName ((0, 0)))) (taskId := some 3)
  |>.addTest "on the x-axis" (do
      return assertEqual "x-axis" (StarChart.axisName ((5, 0)))) (taskId := some 3)
  |>.addTest "on the y-axis" (do
      return assertEqual "y-axis" (StarChart.axisName ((0, -3)))) (taskId := some 3)
  |>.addTest "on no axis" (do
      return assertEqual "none" (StarChart.axisName ((2, -3)))) (taskId := some 3)
  |>.addTest "the second star is closer" (do
      return assertEqual (("Deneb", 2)) (StarChart.closerStar ((0, 0)) (("Vega", 3, 4)) (("Deneb", 1, 1)))) (taskId := some 4)
  |>.addTest "the first star is closer" (do
      return assertEqual (("Vega", 1)) (StarChart.closerStar ((0, 0)) (("Vega", 1, 0)) (("Deneb", 0, -2)))) (taskId := some 4)
  |>.addTest "equally far stars give the first one" (do
      return assertEqual (("Vega", 1)) (StarChart.closerStar ((0, 0)) (("Vega", 1, 0)) (("Deneb", 0, -1)))) (taskId := some 4)
  |>.addTest "measuring from another position" (do
      return assertEqual (("Rigel", 5)) (StarChart.closerStar ((10, 10)) (("Altair", 0, 0)) (("Rigel", 9, 12)))) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [starChartTests]
