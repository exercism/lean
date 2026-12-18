import LeanTest
import GuardiansScale

open LeanTest

def guardiansScaleTests : TestSuite :=
  (TestSuite.empty "GuardiansScale")
  |>.addTest "a load the bridge can bear" (do
      return assertEqual (some (⟨30, by decide⟩ : GuardiansScale.Load)) (GuardiansScale.mkLoad 30)) (taskId := some 1)
  |>.addTest "too heavy" (do
      return assertEqual ((none : Option GuardiansScale.Load)) (GuardiansScale.mkLoad 200)) (taskId := some 1)
  |>.addTest "the heaviest load" (do
      return assertEqual (some (⟨130, by decide⟩ : GuardiansScale.Load)) (GuardiansScale.mkLoad 130)) (taskId := some 1)
  |>.addTest "just too heavy" (do
      return assertEqual ((none : Option GuardiansScale.Load)) (GuardiansScale.mkLoad 131)) (taskId := some 1)
  |>.addTest "an empty scale" (do
      return assertEqual (some (⟨0, by decide⟩ : GuardiansScale.Load)) (GuardiansScale.mkLoad 0)) (taskId := some 1)
  |>.addTest "a heavy load" (do
      return assertEqual true (GuardiansScale.isHeavy ((⟨30, by decide⟩ : GuardiansScale.Load)))) (taskId := some 2)
  |>.addTest "a light load" (do
      return assertEqual false (GuardiansScale.isHeavy ((⟨16, by decide⟩ : GuardiansScale.Load)))) (taskId := some 2)
  |>.addTest "exactly eighteen stone" (do
      return assertEqual true (GuardiansScale.isHeavy ((⟨18, by decide⟩ : GuardiansScale.Load)))) (taskId := some 2)
  |>.addTest "one stone more" (do
      return assertEqual (some (⟨31, by decide⟩ : GuardiansScale.Load)) (GuardiansScale.addStone ((⟨30, by decide⟩ : GuardiansScale.Load)))) (taskId := some 3)
  |>.addTest "one stone more on the heaviest load" (do
      return assertEqual ((none : Option GuardiansScale.Load)) (GuardiansScale.addStone ((⟨130, by decide⟩ : GuardiansScale.Load)))) (taskId := some 3)
  |>.addTest "becoming heavy" (do
      return assertEqual (some (⟨18, by decide⟩ : GuardiansScale.Load)) (GuardiansScale.addStone ((⟨17, by decide⟩ : GuardiansScale.Load)))) (taskId := some 3)
  |>.addTest "a mixed party" (do
      return assertEqual ["Tobin", "Varro"] (GuardiansScale.sendAlone ([("Tobin", 30), ("Sefa", 16), ("automaton", 250), ("Varro", 18)]))) (taskId := some 4)
  |>.addTest "no travelers" (do
      return assertEqual (([] : List String)) (GuardiansScale.sendAlone (([] : List (String × Nat))))) (taskId := some 4)
  |>.addTest "nobody crosses alone" (do
      return assertEqual (([] : List String)) (GuardiansScale.sendAlone ([("Sefa", 16), ("automaton", 131)]))) (taskId := some 4)
  |>.addTest "the heaviest traveler crosses alone" (do
      return assertEqual ["Mirel"] (GuardiansScale.sendAlone ([("Mirel", 130)]))) (taskId := some 4)
  |>.addTest "the toll for a heavy load" (do
      return assertEqual 20 (GuardiansScale.toll ((⟨30, by decide⟩ : GuardiansScale.Load)))) (taskId := some 5)
  |>.addTest "the toll for exactly eighteen stone" (do
      return assertEqual 10 (GuardiansScale.toll ((⟨18, by decide⟩ : GuardiansScale.Load)))) (taskId := some 5)
  |>.addTest "the toll for a very heavy load" (do
      return assertEqual 5 (GuardiansScale.toll ((⟨70, by decide⟩ : GuardiansScale.Load)))) (taskId := some 5)
  |>.addTest "the toll for the heaviest load" (do
      return assertEqual 5 (GuardiansScale.toll ((⟨130, by decide⟩ : GuardiansScale.Load)))) (taskId := some 5)
  |>.addTest "the toll for a light load" (do
      return assertEqual 0 (GuardiansScale.toll ((⟨4, by decide⟩ : GuardiansScale.Load)))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [guardiansScaleTests]
