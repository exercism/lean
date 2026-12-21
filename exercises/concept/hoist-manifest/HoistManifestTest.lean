import LeanTest
import HoistManifest

open LeanTest

def hoistManifestTests : TestSuite :=
  (TestSuite.empty "HoistManifest")
  |>.addTest "both loads are known" (do
      return assertEqual (some 215) (HoistManifest.sharedLoad (some 120) (some 95))) (taskId := some 1)
  |>.addTest "the second load is not known" (do
      return assertEqual (none : Option Nat) (HoistManifest.sharedLoad (some 120) none)) (taskId := some 1)
  |>.addTest "the first load is not known" (do
      return assertEqual (none : Option Nat) (HoistManifest.sharedLoad none (some 95))) (taskId := some 1)
  |>.addTest "no load is known" (do
      return assertEqual (none : Option Nat) (HoistManifest.sharedLoad none none)) (taskId := some 1)
  |>.addTest "a function and a value that passed" (do
      return assertEqual (.ok 3 : HoistManifest.Checked Nat) ((· + ·) <$> HoistManifest.Checked.ok 1 <*> HoistManifest.Checked.ok 2)) (taskId := some 2)
  |>.addTest "faults on both sides" (do
      return assertEqual (.faults ["no rider", "no lamp"] : HoistManifest.Checked Nat) ((· + ·) <$> (HoistManifest.Checked.faults ["no rider"] : HoistManifest.Checked Nat) <*> (HoistManifest.Checked.faults ["no lamp"] : HoistManifest.Checked Nat))) (taskId := some 2)
  |>.addTest "faults on the left only" (do
      return assertEqual (.faults ["a", "b"] : HoistManifest.Checked Nat) ((· + ·) <$> (HoistManifest.Checked.faults ["a", "b"] : HoistManifest.Checked Nat) <*> HoistManifest.Checked.ok 2)) (taskId := some 2)
  |>.addTest "faults on the right only" (do
      return assertEqual (.faults ["c"] : HoistManifest.Checked Nat) ((· + ·) <$> HoistManifest.Checked.ok 1 <*> (HoistManifest.Checked.faults ["c"] : HoistManifest.Checked Nat))) (taskId := some 2)
  |>.addTest "pure passes" (do
      return assertEqual (.ok 5 : HoistManifest.Checked Nat) ((pure 5 : HoistManifest.Checked Nat))) (taskId := some 2)
  |>.addTest "mapping over a value that passed" (do
      return assertEqual (.ok 42 : HoistManifest.Checked Nat) ((· * 2) <$> HoistManifest.Checked.ok 21)) (taskId := some 2)
  |>.addTest "mapping over faults" (do
      return assertEqual (.faults ["d"] : HoistManifest.Checked Nat) ((· * 2) <$> (HoistManifest.Checked.faults ["d"] : HoistManifest.Checked Nat))) (taskId := some 2)
  |>.addTest "three parts with faults in the first and the last" (do
      return assertEqual (.faults ["x", "y", "z"] : HoistManifest.Checked Nat) ((fun a b c => a + b + c) <$> (HoistManifest.Checked.faults ["x"] : HoistManifest.Checked Nat) <*> HoistManifest.Checked.ok 1 <*> (HoistManifest.Checked.faults ["y", "z"] : HoistManifest.Checked Nat))) (taskId := some 2)
  |>.addTest "a manifest without faults" (do
      return assertEqual (.ok { rider := "Sefa", load := 110, lamps := 2 } : HoistManifest.Checked HoistManifest.Manifest) (HoistManifest.checkManifest "Sefa" 110 2)) (taskId := some 3)
  |>.addTest "a manifest with three faults" (do
      return assertEqual (.faults ["no rider", "450 stone is too heavy", "no lamp"] : HoistManifest.Checked HoistManifest.Manifest) (HoistManifest.checkManifest "" 450 0)) (taskId := some 3)
  |>.addTest "a manifest with one fault" (do
      return assertEqual (.faults ["no lamp"] : HoistManifest.Checked HoistManifest.Manifest) (HoistManifest.checkManifest "Tobin" 140 0)) (taskId := some 3)
  |>.addTest "the heaviest load that passes" (do
      return assertEqual (.ok { rider := "Brann", load := 300, lamps := 1 } : HoistManifest.Checked HoistManifest.Manifest) (HoistManifest.checkManifest "Brann" 300 1)) (taskId := some 3)
  |>.addTest "a manifest with two faults" (do
      return assertEqual (.faults ["no rider", "301 stone is too heavy"] : HoistManifest.Checked HoistManifest.Manifest) (HoistManifest.checkManifest "" 301 4)) (taskId := some 3)
  |>.addTest "the given check of a rider" (do
      return assertEqual (.faults ["no rider"] : HoistManifest.Checked String) (HoistManifest.checkRider "")) (taskId := some 3)
  |>.addTest "the given check of a load" (do
      return assertEqual (.ok 300 : HoistManifest.Checked Nat) (HoistManifest.checkLoad 300)) (taskId := some 3)
  |>.addTest "the given check of the lamps" (do
      return assertEqual (.faults ["no lamp"] : HoistManifest.Checked Nat) (HoistManifest.checkLamps 0)) (taskId := some 3)
  |>.addTest "a crew without faults" (do
      return assertEqual (.ok [{ rider := "Sefa", load := 110, lamps := 2 }, { rider := "Tobin", load := 140, lamps := 1 }] : HoistManifest.Checked (List HoistManifest.Manifest)) (HoistManifest.checkCrew [("Sefa", 110, 2), ("Tobin", 140, 1)])) (taskId := some 4)
  |>.addTest "faults in every entry" (do
      return assertEqual (.faults ["no lamp", "no rider", "310 stone is too heavy", "no lamp"] : HoistManifest.Checked (List HoistManifest.Manifest)) (HoistManifest.checkCrew [("Sefa", 110, 0), ("", 140, 1), ("Brann", 310, 0)])) (taskId := some 4)
  |>.addTest "a crew of nobody" (do
      return assertEqual (.ok [] : HoistManifest.Checked (List HoistManifest.Manifest)) (HoistManifest.checkCrew [])) (taskId := some 4)
  |>.addTest "one faulty entry among good ones" (do
      return assertEqual (.faults ["999 stone is too heavy"] : HoistManifest.Checked (List HoistManifest.Manifest)) (HoistManifest.checkCrew [("Sefa", 110, 2), ("Tobin", 999, 1), ("Brann", 90, 3)])) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [hoistManifestTests]
