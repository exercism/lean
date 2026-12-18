import LeanTest
import RaceToTheGate

open LeanTest

def raceToTheGateTests : TestSuite :=
  (TestSuite.empty "RaceToTheGate")
  |>.addTest "the first runner is faster" (do
      return assertEqual (Ordering.lt) (RaceToTheGate.compareRunners ({ name := "Brann", time := 1500 } : RaceToTheGate.Runner) ({ name := "Sefa", time := 1620 } : RaceToTheGate.Runner))) (taskId := some 1)
  |>.addTest "the second runner is faster" (do
      return assertEqual (Ordering.gt) (RaceToTheGate.compareRunners ({ name := "Brann", time := 1700 } : RaceToTheGate.Runner) ({ name := "Sefa", time := 1620 } : RaceToTheGate.Runner))) (taskId := some 1)
  |>.addTest "a tie broken by name" (do
      return assertEqual (Ordering.gt) (RaceToTheGate.compareRunners ({ name := "Tobin", time := 1500 } : RaceToTheGate.Runner) ({ name := "Brann", time := 1500 } : RaceToTheGate.Runner))) (taskId := some 1)
  |>.addTest "a time beats a name" (do
      return assertEqual (Ordering.lt) (RaceToTheGate.compareRunners ({ name := "Varro", time := 1499 } : RaceToTheGate.Runner) ({ name := "Brann", time := 1500 } : RaceToTheGate.Runner))) (taskId := some 1)
  |>.addTest "the same runner" (do
      return assertEqual (Ordering.eq) (RaceToTheGate.compareRunners ({ name := "Brann", time := 1500 } : RaceToTheGate.Runner) ({ name := "Brann", time := 1500 } : RaceToTheGate.Runner))) (taskId := some 1)
  |>.addTest "four times" (do
      return assertEqual [1500, 1555, 1620] (RaceToTheGate.podium [1620, 1500, 1910, 1555])) (taskId := some 2)
  |>.addTest "a single time" (do
      return assertEqual [1700] (RaceToTheGate.podium [1700])) (taskId := some 2)
  |>.addTest "no times" (do
      return assertEqual (([] : List Nat)) (RaceToTheGate.podium (([] : List Nat)))) (taskId := some 2)
  |>.addTest "equal times" (do
      return assertEqual [1500, 1600, 1600] (RaceToTheGate.podium [1600, 1500, 1600, 1600])) (taskId := some 2)
  |>.addTest "three runners with a tie" (do
      return assertEqual ["Brann", "Tobin", "Sefa"] (RaceToTheGate.rankRunners ([{ name := "Sefa", time := 1620 }, { name := "Tobin", time := 1500 }, { name := "Brann", time := 1500 }] : List RaceToTheGate.Runner))) (taskId := some 3)
  |>.addTest "no runners" (do
      return assertEqual (([] : List String)) (RaceToTheGate.rankRunners (([] : List RaceToTheGate.Runner)))) (taskId := some 3)
  |>.addTest "runners in reverse order" (do
      return assertEqual ["Rook", "Pike", "Oskar", "Mirel"] (RaceToTheGate.rankRunners ([{ name := "Mirel", time := 2000 }, { name := "Oskar", time := 1800 }, { name := "Pike", time := 1600 }, { name := "Rook", time := 1400 }] : List RaceToTheGate.Runner))) (taskId := some 3)
  |>.addTest "second place" (do
      return assertEqual (some 2) (RaceToTheGate.place ([{ name := "Sefa", time := 1620 }, { name := "Tobin", time := 1500 }, { name := "Brann", time := 1500 }] : List RaceToTheGate.Runner) "Tobin")) (taskId := some 4)
  |>.addTest "no such runner" (do
      return assertEqual ((none : Option Nat)) (RaceToTheGate.place ([{ name := "Sefa", time := 1620 }] : List RaceToTheGate.Runner) "Mirel")) (taskId := some 4)
  |>.addTest "first place" (do
      return assertEqual (some 1) (RaceToTheGate.place ([{ name := "Sefa", time := 1620 }, { name := "Tobin", time := 1500 }] : List RaceToTheGate.Runner) "Tobin")) (taskId := some 4)
  |>.addTest "last place" (do
      return assertEqual (some 3) (RaceToTheGate.place ([{ name := "Sefa", time := 1620 }, { name := "Tobin", time := 1500 }, { name := "Brann", time := 1500 }] : List RaceToTheGate.Runner) "Sefa")) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [raceToTheGateTests]
