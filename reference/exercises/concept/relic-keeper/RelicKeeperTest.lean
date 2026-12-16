import LeanTest
import RelicKeeper

open LeanTest

def relicKeeperTests : TestSuite :=
  (TestSuite.empty "RelicKeeper")
  |>.addTest "the label of a lantern" (do
      return assertEqual "Sola lantern" (RelicKeeper.Relic.label ({ maker := "Sola", facets := 50, lit := true } : RelicKeeper.Lantern))) (taskId := some 1)
  |>.addTest "a lantern that is lit" (do
      return assertEqual 100 (RelicKeeper.Relic.draw ({ maker := "Sola", facets := 50, lit := true } : RelicKeeper.Lantern))) (taskId := some 1)
  |>.addTest "a lantern that is dark" (do
      return assertEqual 1 (RelicKeeper.Relic.draw ({ maker := "Sola", facets := 50, lit := false } : RelicKeeper.Lantern))) (taskId := some 1)
  |>.addTest "a large lantern" (do
      return assertEqual 170 (RelicKeeper.Relic.draw ({ maker := "Vista", facets := 85, lit := true } : RelicKeeper.Lantern))) (taskId := some 1)
  |>.addTest "the label of a chime" (do
      return assertEqual "Gate chime" (RelicKeeper.Relic.label ({ room := "Gate", volume := 25 } : RelicKeeper.Chime))) (taskId := some 2)
  |>.addTest "a chime" (do
      return assertEqual 7 (RelicKeeper.Relic.draw ({ room := "Gate", volume := 25 } : RelicKeeper.Chime))) (taskId := some 2)
  |>.addTest "a silent chime" (do
      return assertEqual 5 (RelicKeeper.Relic.draw ({ room := "Hall", volume := 0 } : RelicKeeper.Chime))) (taskId := some 2)
  |>.addTest "a chime at a round volume" (do
      return assertEqual 14 (RelicKeeper.Relic.draw ({ room := "Hall", volume := 90 } : RelicKeeper.Chime))) (taskId := some 2)
  |>.addTest "two chimes" (do
      return assertEqual 12 (RelicKeeper.totalDraw ([{ room := "Gate", volume := 25 }, { room := "Hall", volume := 0 }] : List RelicKeeper.Chime))) (taskId := some 3)
  |>.addTest "no relics" (do
      return assertEqual 0 (RelicKeeper.totalDraw (([] : List RelicKeeper.Lantern)))) (taskId := some 3)
  |>.addTest "two lanterns" (do
      return assertEqual 101 (RelicKeeper.totalDraw ([{ maker := "Sola", facets := 50, lit := true }, { maker := "Vista", facets := 85, lit := false }] : List RelicKeeper.Lantern))) (taskId := some 3)
  |>.addTest "a lantern" (do
      return assertEqual "Sola lantern: 100 sparks" (RelicKeeper.statusLine ({ maker := "Sola", facets := 50, lit := true } : RelicKeeper.Lantern))) (taskId := some 4)
  |>.addTest "the status of a chime" (do
      return assertEqual "Hall chime: 14 sparks" (RelicKeeper.statusLine ({ room := "Hall", volume := 90 } : RelicKeeper.Chime))) (taskId := some 4)
  |>.addTest "the status of a lantern that is dark" (do
      return assertEqual "Vista lantern: 1 sparks" (RelicKeeper.statusLine ({ maker := "Vista", facets := 85, lit := false } : RelicKeeper.Lantern))) (taskId := some 4)
  |>.addTest "the chime that draws more" (do
      return assertEqual (some "Hall chime") (RelicKeeper.mostDraw ([{ room := "Gate", volume := 25 }, { room := "Hall", volume := 90 }] : List RelicKeeper.Chime))) (taskId := some 5)
  |>.addTest "no relic draws the most in an empty list" (do
      return assertEqual ((none : Option String)) (RelicKeeper.mostDraw (([] : List RelicKeeper.Chime)))) (taskId := some 5)
  |>.addTest "a tie goes to the first relic" (do
      return assertEqual (some "Vista lantern") (RelicKeeper.mostDraw ([{ maker := "Sola", facets := 40, lit := false }, { maker := "Vista", facets := 50, lit := true }, { maker := "Nova", facets := 50, lit := true }] : List RelicKeeper.Lantern))) (taskId := some 5)
  |>.addTest "a single relic" (do
      return assertEqual (some "Sola lantern") (RelicKeeper.mostDraw ([{ maker := "Sola", facets := 40, lit := false }] : List RelicKeeper.Lantern))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [relicKeeperTests]
