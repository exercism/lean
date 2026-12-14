import LeanTest
import RaceResults

open LeanTest

def raceResultsTests : TestSuite :=
  (TestSuite.empty "RaceResults")
  |>.addTest "the first runner is faster" (do
      return assertEqual (Ordering.lt) (RaceResults.compareRunners ({ name := "Ana", time := 1500 } : RaceResults.Runner) ({ name := "Ben", time := 1620 } : RaceResults.Runner))) (taskId := some 1)
  |>.addTest "the second runner is faster" (do
      return assertEqual (Ordering.gt) (RaceResults.compareRunners ({ name := "Ana", time := 1700 } : RaceResults.Runner) ({ name := "Ben", time := 1620 } : RaceResults.Runner))) (taskId := some 1)
  |>.addTest "a tie broken by name" (do
      return assertEqual (Ordering.gt) (RaceResults.compareRunners ({ name := "Cleo", time := 1500 } : RaceResults.Runner) ({ name := "Ana", time := 1500 } : RaceResults.Runner))) (taskId := some 1)
  |>.addTest "a time beats a name" (do
      return assertEqual (Ordering.lt) (RaceResults.compareRunners ({ name := "Zoe", time := 1499 } : RaceResults.Runner) ({ name := "Ana", time := 1500 } : RaceResults.Runner))) (taskId := some 1)
  |>.addTest "the same runner" (do
      return assertEqual (Ordering.eq) (RaceResults.compareRunners ({ name := "Ana", time := 1500 } : RaceResults.Runner) ({ name := "Ana", time := 1500 } : RaceResults.Runner))) (taskId := some 1)
  |>.addTest "four times" (do
      return assertEqual [1500, 1555, 1620] (RaceResults.podium [1620, 1500, 1910, 1555])) (taskId := some 2)
  |>.addTest "a single time" (do
      return assertEqual [1700] (RaceResults.podium [1700])) (taskId := some 2)
  |>.addTest "no times" (do
      return assertEqual (([] : List Nat)) (RaceResults.podium (([] : List Nat)))) (taskId := some 2)
  |>.addTest "equal times" (do
      return assertEqual [1500, 1600, 1600] (RaceResults.podium [1600, 1500, 1600, 1600])) (taskId := some 2)
  |>.addTest "three runners with a tie" (do
      return assertEqual ["Ana", "Cleo", "Ben"] (RaceResults.rankRunners ([{ name := "Ben", time := 1620 }, { name := "Cleo", time := 1500 }, { name := "Ana", time := 1500 }] : List RaceResults.Runner))) (taskId := some 3)
  |>.addTest "no runners" (do
      return assertEqual (([] : List String)) (RaceResults.rankRunners (([] : List RaceResults.Runner)))) (taskId := some 3)
  |>.addTest "runners in reverse order" (do
      return assertEqual ["Gus", "Fay", "Eli", "Dara"] (RaceResults.rankRunners ([{ name := "Dara", time := 2000 }, { name := "Eli", time := 1800 }, { name := "Fay", time := 1600 }, { name := "Gus", time := 1400 }] : List RaceResults.Runner))) (taskId := some 3)
  |>.addTest "second place" (do
      return assertEqual (some 2) (RaceResults.place ([{ name := "Ben", time := 1620 }, { name := "Cleo", time := 1500 }, { name := "Ana", time := 1500 }] : List RaceResults.Runner) "Cleo")) (taskId := some 4)
  |>.addTest "no such runner" (do
      return assertEqual ((none : Option Nat)) (RaceResults.place ([{ name := "Ben", time := 1620 }] : List RaceResults.Runner) "Dara")) (taskId := some 4)
  |>.addTest "first place" (do
      return assertEqual (some 1) (RaceResults.place ([{ name := "Ben", time := 1620 }, { name := "Cleo", time := 1500 }] : List RaceResults.Runner) "Cleo")) (taskId := some 4)
  |>.addTest "last place" (do
      return assertEqual (some 3) (RaceResults.place ([{ name := "Ben", time := 1620 }, { name := "Cleo", time := 1500 }, { name := "Ana", time := 1500 }] : List RaceResults.Runner) "Ben")) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [raceResultsTests]
