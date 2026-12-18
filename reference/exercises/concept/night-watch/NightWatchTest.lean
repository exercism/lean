import LeanTest
import NightWatch

open LeanTest

def nightWatchTests : TestSuite :=
  (TestSuite.empty "NightWatch")
  |>.addTest "whoever stood the second watch had the chance" (do
      return assertEqual true ((fun (_ : ∀ c : NightWatch.Crew, NightWatch.OnWatch c → NightWatch.HadChance c) => true) NightWatch.watch_chance)) (taskId := some 1)
  |>.addTest "Brann had the chance and the cutters" (do
      return assertEqual true ((fun (_ : NightWatch.HadChance .brann ∧ NightWatch.HadCutters .brann) => true) NightWatch.brann_suspect)) (taskId := some 2)
  |>.addTest "everyone slept or stood the watch" (do
      return assertEqual true ((fun (_ : ∀ c : NightWatch.Crew, NightWatch.Asleep c ∨ NightWatch.OnWatch c) => true) NightWatch.alibi_or_watch)) (taskId := some 3)
  |>.addTest "the given burned is unchanged" (do
      return assertEqual [1, 7, 11] ([NightWatch.burned 0, NightWatch.burned 3, NightWatch.burned 5])) (taskId := some 4)
  |>.addTest "the candle gives the length of the watch" (do
      return assertEqual true ((fun (_ : ∀ hours : Nat, NightWatch.burned hours = 7 → hours = 3) => true) NightWatch.candle)) (taskId := some 4)
  |>.addTest "every lantern of the corridor was lit" (do
      return assertEqual true ((fun (_ : ∀ n : Nat, NightWatch.Lit n) => true) NightWatch.corridor_lit)) (taskId := some 5)
  |>.addTest "the member of the crew who cut the rope" (do
      return assertEqual true (NightWatch.saboteur == .brann)) (taskId := some 6)
  |>.addTest "the saboteur cut the rope" (do
      return assertEqual true ((fun (_ : NightWatch.CutRope NightWatch.saboteur) => true) NightWatch.saboteur_cut)) (taskId := some 6)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [nightWatchTests]
