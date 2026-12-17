import LeanTest
import CrystalNiches

open LeanTest

def crystalNichesTests : TestSuite :=
  (TestSuite.empty "CrystalNiches")
  |>.addTest "an empty niche" (do
      return assertEqual "empty" (CrystalNiches.nicheAt (#[true, false, true]) 1)) (taskId := some 1)
  |>.addTest "a full niche" (do
      return assertEqual "full" (CrystalNiches.nicheAt (#[true, false, true]) 2)) (taskId := some 1)
  |>.addTest "a niche beyond the row" (do
      return assertEqual "no such niche" (CrystalNiches.nicheAt (#[true, false, true]) 7)) (taskId := some 1)
  |>.addTest "a row without niches" (do
      return assertEqual "no such niche" (CrystalNiches.nicheAt ((#[] : Array Bool)) 0)) (taskId := some 1)
  |>.addTest "filling an empty niche" (do
      return assertEqual (#[true, true, true]) (CrystalNiches.fill (#[true, false, true]) 1)) (taskId := some 2)
  |>.addTest "filling a niche beyond the row" (do
      return assertEqual (#[true, false, true]) (CrystalNiches.fill (#[true, false, true]) 5)) (taskId := some 2)
  |>.addTest "a niche that is already full" (do
      return assertEqual (#[true, false]) (CrystalNiches.fill (#[true, false]) 0)) (taskId := some 2)
  |>.addTest "the last niche" (do
      return assertEqual (#[false, false, true]) (CrystalNiches.fill (#[false, false, false]) 2)) (taskId := some 2)
  |>.addTest "two empty niches" (do
      return assertEqual 2 (CrystalNiches.emptyNiches (#[true, false, false, true]))) (taskId := some 3)
  |>.addTest "no empty niches in a row without niches" (do
      return assertEqual 0 (CrystalNiches.emptyNiches ((#[] : Array Bool)))) (taskId := some 3)
  |>.addTest "a full row" (do
      return assertEqual 0 (CrystalNiches.emptyNiches (#[true, true, true]))) (taskId := some 3)
  |>.addTest "the middle niche is empty" (do
      return assertEqual (some 2) (CrystalNiches.bestEmptyNiche (#[true, false, false, true, false]))) (taskId := some 4)
  |>.addTest "a tie goes to the lower number" (do
      return assertEqual (some 0) (CrystalNiches.bestEmptyNiche (#[false, true, true, true, false]))) (taskId := some 4)
  |>.addTest "no best niche in a full row" (do
      return assertEqual ((none : Option Nat)) (CrystalNiches.bestEmptyNiche (#[true, true]))) (taskId := some 4)
  |>.addTest "no best niche in a row without niches" (do
      return assertEqual ((none : Option Nat)) (CrystalNiches.bestEmptyNiche ((#[] : Array Bool)))) (taskId := some 4)
  |>.addTest "an even number of niches" (do
      return assertEqual (some 1) (CrystalNiches.bestEmptyNiche (#[false, false, true, false]))) (taskId := some 4)
  |>.addTest "a niche after the middle" (do
      return assertEqual (some 3) (CrystalNiches.bestEmptyNiche (#[false, true, true, false, true, true]))) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [crystalNichesTests]
