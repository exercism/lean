import LeanTest
import ArbitersDoor

open LeanTest

def arbitersDoorTests : TestSuite :=
  (TestSuite.empty "ArbitersDoor")
  |>.addTest "the given numeral is unchanged" (do
      return assertEqual 307 (ArbitersDoor.numeral 3 0 7)) (taskId := some 1)
  |>.addTest "the first numeral reads 144" (do
      return assertEqual true ((fun (_ : ArbitersDoor.numeral 1 4 4 = 144) => true) ArbitersDoor.first_numeral)) (taskId := some 1)
  |>.addTest "the second and third numerals read 81 and 225" (do
      return assertEqual true ((fun (_ : ArbitersDoor.numeral 0 8 1 = 81 ∧ ArbitersDoor.numeral 2 2 5 = 225) => true) ArbitersDoor.two_numerals)) (taskId := some 2)
  |>.addTest "the worn numeral reads 63 or 36" (do
      return assertEqual true ((fun (_ : ArbitersDoor.numeral 0 3 6 = 63 ∨ ArbitersDoor.numeral 0 3 6 = 36) => true) ArbitersDoor.doubtful_numeral)) (taskId := some 3)
  |>.addTest "the given plate is unchanged" (do
      return assertEqual [144, 81, 225, 36] (ArbitersDoor.plate)) (taskId := some 4)
  |>.addTest "nine divides every number on the plate" (do
      return assertEqual true ((fun (_ : ∀ n ∈ ArbitersDoor.plate, n % 9 = 0) => true) ArbitersDoor.plate_nines)) (taskId := some 4)
  |>.addTest "a plate of multiples of nine" (do
      return assertEqual true (ArbitersDoor.allNines [18, 27, 90])) (taskId := some 5)
  |>.addTest "a plate with one other number" (do
      return assertEqual false (ArbitersDoor.allNines [18, 28])) (taskId := some 5)
  |>.addTest "an empty plate" (do
      return assertEqual true (ArbitersDoor.allNines (([] : List Nat)))) (taskId := some 5)
  |>.addTest "a plate whose last number is not a multiple of nine" (do
      return assertEqual false (ArbitersDoor.allNines [9, 0, 81, 100])) (taskId := some 5)
  |>.addTest "Varro went through the door" (do
      return assertEqual true ((fun (_ : ArbitersDoor.Entered .varro) => true) ArbitersDoor.varro_entered)) (taskId := some 6)
  |>.addTest "Ilva went through the door" (do
      return assertEqual true ((fun (_ : ArbitersDoor.Entered .ilva) => true) ArbitersDoor.ilva_entered)) (taskId := some 6)
  |>.addTest "the traveler who carried a lens through the door" (do
      return assertEqual true (ArbitersDoor.lensBearer == .ilva)) (taskId := some 7)
  |>.addTest "the lens bearer had a lens and went through the door" (do
      return assertEqual true ((fun (_ : ArbitersDoor.HasLens ArbitersDoor.lensBearer ∧ ArbitersDoor.Entered ArbitersDoor.lensBearer) => true) ArbitersDoor.lensBearer_entered)) (taskId := some 7)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [arbitersDoorTests]
