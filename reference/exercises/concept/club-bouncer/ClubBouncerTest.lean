import LeanTest
import ClubBouncer

open LeanTest

def clubBouncerTests : TestSuite :=
  (TestSuite.empty "ClubBouncer")
  |>.addTest "a real age" (do
      return assertEqual (some (⟨30, by decide⟩ : ClubBouncer.Age)) (ClubBouncer.mkAge 30)) (taskId := some 1)
  |>.addTest "too old" (do
      return assertEqual ((none : Option ClubBouncer.Age)) (ClubBouncer.mkAge 200)) (taskId := some 1)
  |>.addTest "the oldest age" (do
      return assertEqual (some (⟨130, by decide⟩ : ClubBouncer.Age)) (ClubBouncer.mkAge 130)) (taskId := some 1)
  |>.addTest "just too old" (do
      return assertEqual ((none : Option ClubBouncer.Age)) (ClubBouncer.mkAge 131)) (taskId := some 1)
  |>.addTest "a newborn" (do
      return assertEqual (some (⟨0, by decide⟩ : ClubBouncer.Age)) (ClubBouncer.mkAge 0)) (taskId := some 1)
  |>.addTest "an adult" (do
      return assertEqual true (ClubBouncer.isAdult ((⟨30, by decide⟩ : ClubBouncer.Age)))) (taskId := some 2)
  |>.addTest "a teenager" (do
      return assertEqual false (ClubBouncer.isAdult ((⟨16, by decide⟩ : ClubBouncer.Age)))) (taskId := some 2)
  |>.addTest "exactly eighteen" (do
      return assertEqual true (ClubBouncer.isAdult ((⟨18, by decide⟩ : ClubBouncer.Age)))) (taskId := some 2)
  |>.addTest "a year older" (do
      return assertEqual (some (⟨31, by decide⟩ : ClubBouncer.Age)) (ClubBouncer.birthday ((⟨30, by decide⟩ : ClubBouncer.Age)))) (taskId := some 3)
  |>.addTest "a birthday at the oldest age" (do
      return assertEqual ((none : Option ClubBouncer.Age)) (ClubBouncer.birthday ((⟨130, by decide⟩ : ClubBouncer.Age)))) (taskId := some 3)
  |>.addTest "turning eighteen" (do
      return assertEqual (some (⟨18, by decide⟩ : ClubBouncer.Age)) (ClubBouncer.birthday ((⟨17, by decide⟩ : ClubBouncer.Age)))) (taskId := some 3)
  |>.addTest "a mixed group" (do
      return assertEqual ["Ana", "Dara"] (ClubBouncer.admit ([("Ana", 30), ("Ben", 16), ("Cleo", 250), ("Dara", 18)]))) (taskId := some 4)
  |>.addTest "no guests" (do
      return assertEqual (([] : List String)) (ClubBouncer.admit (([] : List (String × Nat))))) (taskId := some 4)
  |>.addTest "nobody gets in" (do
      return assertEqual (([] : List String)) (ClubBouncer.admit ([("Ben", 16), ("Cleo", 131)]))) (taskId := some 4)
  |>.addTest "the oldest guest gets in" (do
      return assertEqual ["Eli"] (ClubBouncer.admit ([("Eli", 130)]))) (taskId := some 4)
  |>.addTest "the fee for an adult" (do
      return assertEqual 20 (ClubBouncer.entryFee ((⟨30, by decide⟩ : ClubBouncer.Age)))) (taskId := some 5)
  |>.addTest "the fee for a young adult" (do
      return assertEqual 10 (ClubBouncer.entryFee ((⟨18, by decide⟩ : ClubBouncer.Age)))) (taskId := some 5)
  |>.addTest "the fee for an older guest" (do
      return assertEqual 5 (ClubBouncer.entryFee ((⟨70, by decide⟩ : ClubBouncer.Age)))) (taskId := some 5)
  |>.addTest "the fee at the oldest age" (do
      return assertEqual 5 (ClubBouncer.entryFee ((⟨130, by decide⟩ : ClubBouncer.Age)))) (taskId := some 5)
  |>.addTest "the fee for a child" (do
      return assertEqual 0 (ClubBouncer.entryFee ((⟨4, by decide⟩ : ClubBouncer.Age)))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [clubBouncerTests]
