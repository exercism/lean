import LeanTest
import GardenPlots

open LeanTest

def gardenPlotsTests : TestSuite :=
  (TestSuite.empty "GardenPlots")
  |>.addTest "the three kinds of plot" (do
      return assertEqual ([GardenPlots.Plot.rectangle 3 4, GardenPlots.Plot.square 3, GardenPlots.Plot.lShape 5 2]) ([GardenPlots.Plot.rectangle 3 4, GardenPlots.Plot.square 3, GardenPlots.Plot.lShape 5 2])) (taskId := some 1)
  |>.addTest "the area of a rectangle" (do
      return assertEqual 10 (GardenPlots.area (GardenPlots.Plot.rectangle 2 5))) (taskId := some 2)
  |>.addTest "the area of a square" (do
      return assertEqual 9 (GardenPlots.area (GardenPlots.Plot.square 3))) (taskId := some 2)
  |>.addTest "the area of an L-shape" (do
      return assertEqual 15 (GardenPlots.area (GardenPlots.Plot.lShape 4 1))) (taskId := some 2)
  |>.addTest "the area of a thin L-shape" (do
      return assertEqual 9 (GardenPlots.area (GardenPlots.Plot.lShape 5 4))) (taskId := some 2)
  |>.addTest "the fence of a rectangle" (do
      return assertEqual 14 (GardenPlots.fenceLength (GardenPlots.Plot.rectangle 2 5))) (taskId := some 3)
  |>.addTest "the fence of a square" (do
      return assertEqual 12 (GardenPlots.fenceLength (GardenPlots.Plot.square 3))) (taskId := some 3)
  |>.addTest "the fence of an L-shape" (do
      return assertEqual 16 (GardenPlots.fenceLength (GardenPlots.Plot.lShape 4 1))) (taskId := some 3)
  |>.addTest "resizing a rectangle" (do
      return assertEqual (GardenPlots.Plot.rectangle 4 10) (GardenPlots.resize (GardenPlots.Plot.rectangle 2 5) 2)) (taskId := some 4)
  |>.addTest "resizing a square" (do
      return assertEqual (GardenPlots.Plot.square 6) (GardenPlots.resize (GardenPlots.Plot.square 3) 2)) (taskId := some 4)
  |>.addTest "resizing an L-shape" (do
      return assertEqual (GardenPlots.Plot.lShape 12 3) (GardenPlots.resize (GardenPlots.Plot.lShape 4 1) 3)) (taskId := some 4)
  |>.addTest "a factor of 1 keeps the plot" (do
      return assertEqual (GardenPlots.Plot.rectangle 7 3) (GardenPlots.resize (GardenPlots.Plot.rectangle 7 3) 1)) (taskId := some 4)
  |>.addTest "the second plot is larger" (do
      return assertEqual (GardenPlots.Plot.rectangle 2 5) (GardenPlots.largerPlot (GardenPlots.Plot.square 3) (GardenPlots.Plot.rectangle 2 5))) (taskId := some 5)
  |>.addTest "equal areas give the first plot" (do
      return assertEqual (GardenPlots.Plot.square 4) (GardenPlots.largerPlot (GardenPlots.Plot.square 4) (GardenPlots.Plot.rectangle 2 8))) (taskId := some 5)
  |>.addTest "the first plot is larger" (do
      return assertEqual (GardenPlots.Plot.lShape 6 2) (GardenPlots.largerPlot (GardenPlots.Plot.lShape 6 2) (GardenPlots.Plot.square 5))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [gardenPlotsTests]
