import LeanTest
import DungeonDelver

open LeanTest

def dungeonDelverTests : TestSuite :=
  (TestSuite.empty "DungeonDelver")
  |>.addTest "room 1 has 50 gold" (do
      return assertEqual (some 50) (DungeonDelver.treasureIn 1)) (taskId := some 1)
  |>.addTest "room 3 has 120 gold" (do
      return assertEqual (some 120) (DungeonDelver.treasureIn 3)) (taskId := some 1)
  |>.addTest "room 7 has 5 gold" (do
      return assertEqual (some 5) (DungeonDelver.treasureIn 7)) (taskId := some 1)
  |>.addTest "room 4 is empty" (do
      return assertEqual (none) (DungeonDelver.treasureIn 4)) (taskId := some 1)
  |>.addTest "room 0 is empty" (do
      return assertEqual (none) (DungeonDelver.treasureIn 0)) (taskId := some 1)
  |>.addTest "a room with gold" (do
      return assertEqual 50 (DungeonDelver.goldOrZero 1)) (taskId := some 2)
  |>.addTest "an empty room" (do
      return assertEqual 0 (DungeonDelver.goldOrZero 2)) (taskId := some 2)
  |>.addTest "the charm doubles the gold" (do
      return assertEqual (some 10) (DungeonDelver.withCharm 7)) (taskId := some 3)
  |>.addTest "the charm doubles a big pile" (do
      return assertEqual (some 240) (DungeonDelver.withCharm 3)) (taskId := some 3)
  |>.addTest "the charm finds nothing in an empty room" (do
      return assertEqual (none) (DungeonDelver.withCharm 2)) (taskId := some 3)
  |>.addTest "a key in a room with gold" (do
      return assertEqual (some 120) (DungeonDelver.treasureBehind 1)) (taskId := some 4)
  |>.addTest "a key in an empty room" (do
      return assertEqual (none) (DungeonDelver.treasureBehind 2)) (taskId := some 4)
  |>.addTest "another key in a room with gold" (do
      return assertEqual (some 5) (DungeonDelver.treasureBehind 3)) (taskId := some 4)
  |>.addTest "a door without a known key" (do
      return assertEqual (none) (DungeonDelver.treasureBehind 9)) (taskId := some 4)
  |>.addTest "the first room is empty" (do
      return assertEqual (some 5) (DungeonDelver.firstTreasure 4 7)) (taskId := some 5)
  |>.addTest "the first room has gold" (do
      return assertEqual (some 50) (DungeonDelver.firstTreasure 1 7)) (taskId := some 5)
  |>.addTest "both rooms are empty" (do
      return assertEqual (none) (DungeonDelver.firstTreasure 2 4)) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [dungeonDelverTests]
