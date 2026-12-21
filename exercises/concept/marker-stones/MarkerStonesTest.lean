import LeanTest
import MarkerStones

open LeanTest

def markerStonesTests : TestSuite :=
  (TestSuite.empty "MarkerStones")
  |>.addTest "a new stone between two others" (do
      return assertEqual ([(120, "Anvil"), (300, "Lamp"), (450, "Well"), (700, "Fork"), (980, "Fork")]) ((MarkerStones.addStone (Std.TreeMap.ofList [(450, "Well"), (120, "Anvil"), (980, "Fork"), (700, "Fork")]) 300 "Lamp").toList)) (taskId := some 1)
  |>.addTest "a stone that is read twice" (do
      return assertEqual ([(120, "Anvil"), (450, "Well or Wall"), (700, "Fork"), (980, "Fork")]) ((MarkerStones.addStone (Std.TreeMap.ofList [(450, "Well"), (120, "Anvil"), (980, "Fork"), (700, "Fork")]) 450 "Wall").toList)) (taskId := some 1)
  |>.addTest "the first stone of a record" (do
      return assertEqual ([(60, "Gate")]) ((MarkerStones.addStone ({} : Std.TreeMap Nat String) 60 "Gate").toList)) (taskId := some 1)
  |>.addTest "a stone that is read three times" (do
      return assertEqual ([(5, "Ash or Ask or Asp")]) ((MarkerStones.addStone (MarkerStones.addStone (Std.TreeMap.ofList [(5, "Ash")]) 5 "Ask") 5 "Asp").toList)) (taskId := some 1)
  |>.addTest "a stone before all others" (do
      return assertEqual ([0, 120, 450, 700, 980]) ((MarkerStones.addStone (Std.TreeMap.ofList [(450, "Well"), (120, "Anvil"), (980, "Fork"), (700, "Fork")]) 0 "Camp").keys)) (taskId := some 1)
  |>.addTest "four stones" (do
      return assertEqual "120: Anvil, 450: Well, 700: Fork, 980: Fork" (MarkerStones.route (Std.TreeMap.ofList [(450, "Well"), (120, "Anvil"), (980, "Fork"), (700, "Fork")] : Std.TreeMap Nat String))) (taskId := some 2)
  |>.addTest "no stones" (do
      return assertEqual "" (MarkerStones.route ({} : Std.TreeMap Nat String))) (taskId := some 2)
  |>.addTest "one stone" (do
      return assertEqual "7: Arch" (MarkerStones.route (Std.TreeMap.ofList [(7, "Arch")] : Std.TreeMap Nat String))) (taskId := some 2)
  |>.addTest "stones recorded from the gate back to the camp" (do
      return assertEqual "10: Arch, 20: Bend, 30: Crack" (MarkerStones.route (Std.TreeMap.ofList [(30, "Crack"), (20, "Bend"), (10, "Arch")] : Std.TreeMap Nat String))) (taskId := some 2)
  |>.addTest "between two stones" (do
      return assertEqual "Well, 50 paces back" (MarkerStones.lastPassed (Std.TreeMap.ofList [(450, "Well"), (120, "Anvil"), (980, "Fork"), (700, "Fork")] : Std.TreeMap Nat String) 500)) (taskId := some 3)
  |>.addTest "before the first stone" (do
      return assertEqual "no stone yet" (MarkerStones.lastPassed (Std.TreeMap.ofList [(450, "Well"), (120, "Anvil"), (980, "Fork"), (700, "Fork")] : Std.TreeMap Nat String) 100)) (taskId := some 3)
  |>.addTest "at a stone" (do
      return assertEqual "Fork, 0 paces back" (MarkerStones.lastPassed (Std.TreeMap.ofList [(450, "Well"), (120, "Anvil"), (980, "Fork"), (700, "Fork")] : Std.TreeMap Nat String) 700)) (taskId := some 3)
  |>.addTest "beyond the last stone" (do
      return assertEqual "Fork, 20 paces back" (MarkerStones.lastPassed (Std.TreeMap.ofList [(450, "Well"), (120, "Anvil"), (980, "Fork"), (700, "Fork")] : Std.TreeMap Nat String) 1000)) (taskId := some 3)
  |>.addTest "one pace short of a stone" (do
      return assertEqual "Anvil, 329 paces back" (MarkerStones.lastPassed (Std.TreeMap.ofList [(450, "Well"), (120, "Anvil"), (980, "Fork"), (700, "Fork")] : Std.TreeMap Nat String) 449)) (taskId := some 3)
  |>.addTest "a tunnel without stones" (do
      return assertEqual "no stone yet" (MarkerStones.lastPassed ({} : Std.TreeMap Nat String) 40)) (taskId := some 3)
  |>.addTest "the first stretch is the longest" (do
      return assertEqual 330 (MarkerStones.longestStretch (Std.TreeMap.ofList [(450, "Well"), (120, "Anvil"), (980, "Fork"), (700, "Fork")] : Std.TreeMap Nat String))) (taskId := some 4)
  |>.addTest "no stones at all" (do
      return assertEqual 0 (MarkerStones.longestStretch ({} : Std.TreeMap Nat String))) (taskId := some 4)
  |>.addTest "a single stone" (do
      return assertEqual 0 (MarkerStones.longestStretch (Std.TreeMap.ofList [(800, "Arch")] : Std.TreeMap Nat String))) (taskId := some 4)
  |>.addTest "the last stretch is the longest" (do
      return assertEqual 860 (MarkerStones.longestStretch (Std.TreeMap.ofList [(10, "Arch"), (900, "Drop"), (20, "Bend"), (40, "Crack")] : Std.TreeMap Nat String))) (taskId := some 4)
  |>.addTest "two stones" (do
      return assertEqual 11 (MarkerStones.longestStretch (Std.TreeMap.ofList [(15, "Arch"), (4, "Bend")] : Std.TreeMap Nat String))) (taskId := some 4)
  |>.addTest "a name that is used twice" (do
      return assertEqual ["Anvil", "Fork", "Well"] (MarkerStones.carvedNames (Std.TreeMap.ofList [(450, "Well"), (120, "Anvil"), (980, "Fork"), (700, "Fork")] : Std.TreeMap Nat String))) (taskId := some 5)
  |>.addTest "no names" (do
      return assertEqual ([] : List String) (MarkerStones.carvedNames ({} : Std.TreeMap Nat String))) (taskId := some 5)
  |>.addTest "names out of order along the tunnel" (do
      return assertEqual ["Ash", "Lode", "Pit"] (MarkerStones.carvedNames (Std.TreeMap.ofList [(1, "Pit"), (2, "Ash"), (3, "Lode"), (4, "Ash"), (5, "Pit")] : Std.TreeMap Nat String))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [markerStonesTests]
