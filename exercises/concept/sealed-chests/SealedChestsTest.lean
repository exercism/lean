import LeanTest
import SealedChests

open LeanTest

def sealedChestsTests : TestSuite :=
  (TestSuite.empty "SealedChests")
  |>.addTest "a second item" (do
      return assertEqual ({ number := 7, items := ["lens", "compass"] } : SealedChests.Chest String) (SealedChests.store ({ number := 7, items := ["lens"] } : SealedChests.Chest String) "compass")) (taskId := some 1)
  |>.addTest "a number in an empty chest" (do
      return assertEqual ({ number := 2, items := [40] } : SealedChests.Chest Nat) (SealedChests.store ({ number := 2, items := [] } : SealedChests.Chest Nat) 40)) (taskId := some 1)
  |>.addTest "a third item goes last" (do
      return assertEqual ({ number := 9, items := [true, true, false] } : SealedChests.Chest Bool) (SealedChests.store ({ number := 9, items := [true, true] } : SealedChests.Chest Bool) false)) (taskId := some 1)
  |>.addTest "two chests with items" (do
      return assertEqual ((({ number := 1, items := ["chart", "ink"] } : SealedChests.Chest String), ({ number := 2, items := ["lens"] } : SealedChests.Chest String))) (SealedChests.swapContents ({ number := 1, items := ["lens"] } : SealedChests.Chest String) ({ number := 2, items := ["chart", "ink"] } : SealedChests.Chest String))) (taskId := some 2)
  |>.addTest "an empty chest" (do
      return assertEqual ((({ number := 5, items := [1, 2] } : SealedChests.Chest Nat), ({ number := 6, items := [] } : SealedChests.Chest Nat))) (SealedChests.swapContents ({ number := 5, items := [] } : SealedChests.Chest Nat) ({ number := 6, items := [1, 2] } : SealedChests.Chest Nat))) (taskId := some 2)
  |>.addTest "strings to numbers" (do
      return assertEqual ({ number := 3, items := [4, 5] } : SealedChests.Chest Nat) (SealedChests.mapChest (String.length) ({ number := 3, items := ["lens", "chart"] } : SealedChests.Chest String))) (taskId := some 3)
  |>.addTest "numbers to numbers" (do
      return assertEqual ({ number := 4, items := [2, 4, 6] } : SealedChests.Chest Nat) (SealedChests.mapChest (fun (n : Nat) => n * 2) ({ number := 4, items := [1, 2, 3] } : SealedChests.Chest Nat))) (taskId := some 3)
  |>.addTest "mapping an empty chest" (do
      return assertEqual ({ number := 8, items := [] } : SealedChests.Chest Bool) (SealedChests.mapChest (fun (n : Nat) => n > 2) ({ number := 8, items := [] } : SealedChests.Chest Nat))) (taskId := some 3)
  |>.addTest "the first of two items" (do
      return assertEqual (some ("lens", ({ number := 7, items := ["compass"] } : SealedChests.Chest String))) (SealedChests.takeOut ({ number := 7, items := ["lens", "compass"] } : SealedChests.Chest String))) (taskId := some 4)
  |>.addTest "nothing to take out of an empty chest" (do
      return assertEqual ((none : Option (Nat × SealedChests.Chest Nat))) (SealedChests.takeOut ({ number := 2, items := [] } : SealedChests.Chest Nat))) (taskId := some 4)
  |>.addTest "the last item" (do
      return assertEqual (some (10, ({ number := 3, items := [] } : SealedChests.Chest Nat))) (SealedChests.takeOut ({ number := 3, items := [10] } : SealedChests.Chest Nat))) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [sealedChestsTests]
