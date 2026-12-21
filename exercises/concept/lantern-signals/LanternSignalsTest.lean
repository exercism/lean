import LeanTest
import LanternSignals

open LeanTest

def lanternSignalsTests : TestSuite :=
  (TestSuite.empty "LanternSignals")
  |>.addTest "a dark lantern" (do
      return assertEqual (0b0001101#7) (LanternSignals.light 0b0000101#7 3)) (taskId := some 1)
  |>.addTest "a lantern that is lit already" (do
      return assertEqual (0b0000101#7) (LanternSignals.light 0b0000101#7 0)) (taskId := some 1)
  |>.addTest "the lantern of the Star" (do
      return assertEqual (0b1000000#7) (LanternSignals.light 0b0000000#7 6)) (taskId := some 1)
  |>.addTest "the lantern of Dawn" (do
      return assertEqual (0b1111111#7) (LanternSignals.light 0b1111110#7 0)) (taskId := some 1)
  |>.addTest "the last dark lantern" (do
      return assertEqual (0b1111111#7) (LanternSignals.light 0b1101111#7 4)) (taskId := some 1)
  |>.addTest "four lights" (do
      return assertEqual 4 (LanternSignals.countLit 0b1010011#7)) (taskId := some 2)
  |>.addTest "a dark ring" (do
      return assertEqual 0 (LanternSignals.countLit 0b0000000#7)) (taskId := some 2)
  |>.addTest "a ring with every lantern lit" (do
      return assertEqual 7 (LanternSignals.countLit 0b1111111#7)) (taskId := some 2)
  |>.addTest "a ring of three lanterns" (do
      return assertEqual 2 (LanternSignals.countLit 0b101#3)) (taskId := some 2)
  |>.addTest "a ring of twelve lanterns" (do
      return assertEqual 2 (LanternSignals.countLit 0b100000000001#12)) (taskId := some 2)
  |>.addTest "a ring of a hundred lanterns" (do
      return assertEqual 100 (LanternSignals.countLit (BitVec.allOnes 100))) (taskId := some 2)
  |>.addTest "a ring without lanterns" (do
      return assertEqual 0 (LanternSignals.countLit 0#0)) (taskId := some 2)
  |>.addTest "two lanterns on" (do
      return assertEqual (some 2) (LanternSignals.turnsUntil 0b0000011#7 0b0001100#7)) (taskId := some 3)
  |>.addTest "a light that passes from Star to Dawn" (do
      return assertEqual (some 1) (LanternSignals.turnsUntil 0b1000001#7 0b0000011#7)) (taskId := some 3)
  |>.addTest "no turn at all" (do
      return assertEqual (some 0) (LanternSignals.turnsUntil 0b0101100#7 0b0101100#7)) (taskId := some 3)
  |>.addTest "a different pattern" (do
      return assertEqual ((none : Option Nat)) (LanternSignals.turnsUntil 0b0000011#7 0b0000101#7)) (taskId := some 3)
  |>.addTest "six lanterns on" (do
      return assertEqual (some 6) (LanternSignals.turnsUntil 0b0000110#7 0b0000011#7)) (taskId := some 3)
  |>.addTest "a different number of lights" (do
      return assertEqual ((none : Option Nat)) (LanternSignals.turnsUntil 0b0000111#7 0b0000011#7)) (taskId := some 3)
  |>.addTest "a ring with every lantern lit turns into itself" (do
      return assertEqual (some 0) (LanternSignals.turnsUntil 0b1111111#7 0b1111111#7)) (taskId := some 3)
  |>.addTest "a mirrored pattern" (do
      return assertEqual ((none : Option Nat)) (LanternSignals.turnsUntil 0b0001011#7 0b0001101#7)) (taskId := some 3)
  |>.addTest "lights in both halves" (do
      return assertEqual ((0b011#3, 0b1010#4)) (LanternSignals.dayAndNight 0b1010011#7)) (taskId := some 4)
  |>.addTest "only Stone is lit" (do
      return assertEqual ((0b000#3, 0b0001#4)) (LanternSignals.dayAndNight 0b0001000#7)) (taskId := some 4)
  |>.addTest "only the day is lit" (do
      return assertEqual ((0b111#3, 0b0000#4)) (LanternSignals.dayAndNight 0b0000111#7)) (taskId := some 4)
  |>.addTest "only the night is lit" (do
      return assertEqual ((0b000#3, 0b1111#4)) (LanternSignals.dayAndNight 0b1111000#7)) (taskId := some 4)
  |>.addTest "a dark ring has a dark day and a dark night" (do
      return assertEqual ((0b000#3, 0b0000#4)) (LanternSignals.dayAndNight 0b0000000#7)) (taskId := some 4)
  |>.addTest "Ember and Star" (do
      return assertEqual ((0b100#3, 0b1000#4)) (LanternSignals.dayAndNight 0b1000100#7)) (taskId := some 4)
  |>.addTest "one light becomes two" (do
      return assertEqual (0b1000010#7) (LanternSignals.nextHour 0b0000001#7)) (taskId := some 5)
  |>.addTest "two lights side by side" (do
      return assertEqual (0b1000111#7) (LanternSignals.nextHour 0b0000011#7)) (taskId := some 5)
  |>.addTest "a dark ring stays dark" (do
      return assertEqual (0b0000000#7) (LanternSignals.nextHour 0b0000000#7)) (taskId := some 5)
  |>.addTest "a ring with every lantern lit goes dark" (do
      return assertEqual (0b0000000#7) (LanternSignals.nextHour 0b1111111#7)) (taskId := some 5)
  |>.addTest "a light between two lights goes out" (do
      return assertEqual (0b0110110#7) (LanternSignals.nextHour 0b0011100#7)) (taskId := some 5)
  |>.addTest "Dawn and Star are neighbors" (do
      return assertEqual (0b0100001#7) (LanternSignals.nextHour 0b1000000#7)) (taskId := some 5)
  |>.addTest "three strokes of the hour" (do
      return assertEqual (0b0101011#7) (LanternSignals.nextHour (LanternSignals.nextHour (LanternSignals.nextHour 0b0010000#7)))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [lanternSignalsTests]
