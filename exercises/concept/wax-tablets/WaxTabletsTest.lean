import LeanTest
import WaxTablets

open LeanTest

instance [BEq ε] [BEq α] : BEq (Except ε α) where
  beq
    | .ok a, .ok b => a == b
    | .error a, .error b => a == b
    | _, _ => false

/-- Runs `action`, and returns its result, or the message of its error. -/
def outcome (action : IO α) : IO (Except String α) := do
  try return .ok (← action) catch e => return .error (toString e)

def waxTabletsTests : TestSuite :=
  (TestSuite.empty "WaxTablets")
  |>.addTest "a name with a capital letter" (do
      return assertEqual "rack/ilva.txt" ((WaxTablets.tabletPath "rack" "Ilva").toString)) (taskId := some 1)
  |>.addTest "a rack inside another directory" (do
      return assertEqual "vault/rack/varro.txt" ((WaxTablets.tabletPath ("vault" / "rack") "varro").toString)) (taskId := some 1)
  |>.addTest "a name in capital letters" (do
      return assertEqual (some "sefa.txt") ((WaxTablets.tabletPath "r" "SEFA").fileName)) (taskId := some 1)
  |>.addTest "a tablet with two codes" (do
      return assertEqual ["1618", "2718"] ((← IO.FS.withTempDir fun rack => do IO.FS.writeFile (rack / "ilva.txt") "1618\n2718\n"; WaxTablets.attempts rack "Ilva"))) (taskId := some 2)
  |>.addTest "a visitor without a tablet" (do
      return assertEqual ([] : List String) ((← IO.FS.withTempDir fun rack => do WaxTablets.attempts rack "Varro"))) (taskId := some 2)
  |>.addTest "a tablet with one code" (do
      return assertEqual ["0042"] ((← IO.FS.withTempDir fun rack => do IO.FS.writeFile (rack / "tobin.txt") "0042\n"; WaxTablets.attempts rack "tobin"))) (taskId := some 2)
  |>.addTest "the tablet of somebody else" (do
      return assertEqual ([] : List String) ((← IO.FS.withTempDir fun rack => do IO.FS.writeFile (rack / "ilva.txt") "1618\n"; WaxTablets.attempts rack "Sefa"))) (taskId := some 2)
  |>.addTest "an empty tablet" (do
      return assertEqual ([] : List String) ((← IO.FS.withTempDir fun rack => do IO.FS.writeFile (rack / "brann.txt") ""; WaxTablets.attempts rack "Brann"))) (taskId := some 2)
  |>.addTest "two attempts of one visitor" (do
      return assertEqual ["1618", "2718"] ((← IO.FS.withTempDir fun rack => do WaxTablets.record rack "Ilva" "1618"; WaxTablets.record rack "Ilva" "2718"; WaxTablets.attempts rack "Ilva"))) (taskId := some 3)
  |>.addTest "a new tablet" (do
      return assertEqual "0000\n" ((← IO.FS.withTempDir fun rack => do WaxTablets.record rack "Varro" "0000"; IO.FS.readFile (rack / "varro.txt")))) (taskId := some 3)
  |>.addTest "a tablet that was there before" (do
      return assertEqual "1618\n2718\n" ((← IO.FS.withTempDir fun rack => do IO.FS.writeFile (rack / "ilva.txt") "1618\n"; WaxTablets.record rack "ILVA" "2718"; IO.FS.readFile (rack / "ilva.txt")))) (taskId := some 3)
  |>.addTest "attempts of two visitors" (do
      return assertEqual ((["1", "3"], ["2"])) ((← IO.FS.withTempDir fun rack => do WaxTablets.record rack "Ilva" "1"; WaxTablets.record rack "Varro" "2"; WaxTablets.record rack "Ilva" "3"; pure (← WaxTablets.attempts rack "Ilva", ← WaxTablets.attempts rack "Varro")))) (taskId := some 3)
  |>.addTest "one tablet among other things" (do
      return assertEqual ["ilva"] ((← IO.FS.withTempDir fun rack => do IO.FS.writeFile (rack / "ilva.txt") "1618\n"; IO.FS.writeFile (rack / "rules.md") "three wrong codes lock the door"; pure (← WaxTablets.visitors rack).mergeSort))) (taskId := some 4)
  |>.addTest "an empty rack" (do
      return assertEqual ([] : List String) ((← IO.FS.withTempDir fun rack => do WaxTablets.visitors rack))) (taskId := some 4)
  |>.addTest "three tablets" (do
      return assertEqual ["ilva", "sefa", "varro"] ((← IO.FS.withTempDir fun rack => do IO.FS.writeFile (rack / "varro.txt") ""; IO.FS.writeFile (rack / "ilva.txt") ""; IO.FS.writeFile (rack / "sefa.txt") ""; pure (← WaxTablets.visitors rack).mergeSort))) (taskId := some 4)
  |>.addTest "a directory and a file without an extension" (do
      return assertEqual ["tobin"] ((← IO.FS.withTempDir fun rack => do IO.FS.createDirAll (rack / "spare"); IO.FS.writeFile (rack / "txt") ""; IO.FS.writeFile (rack / "tobin.txt") ""; pure (← WaxTablets.visitors rack).mergeSort))) (taskId := some 4)
  |>.addTest "wiping a tablet with two codes" (do
      return assertEqual 2 ((← IO.FS.withTempDir fun rack => do IO.FS.writeFile (rack / "ilva.txt") "1618\n2718\n"; WaxTablets.wipe rack "Ilva"))) (taskId := some 5)
  |>.addTest "the tablet is gone" (do
      return assertEqual false ((← IO.FS.withTempDir fun rack => do IO.FS.writeFile (rack / "ilva.txt") "1618\n"; let _ ← WaxTablets.wipe rack "Ilva"; (rack / "ilva.txt").pathExists))) (taskId := some 5)
  |>.addTest "the other tablets stay" (do
      return assertEqual "0000\n" ((← IO.FS.withTempDir fun rack => do IO.FS.writeFile (rack / "ilva.txt") "1618\n"; IO.FS.writeFile (rack / "varro.txt") "0000\n"; let _ ← WaxTablets.wipe rack "Ilva"; IO.FS.readFile (rack / "varro.txt")))) (taskId := some 5)
  |>.addTest "a visitor who has no tablet" (do
      return assertEqual (.error "no tablet for Varro" : Except String Nat) ((← IO.FS.withTempDir fun rack => do outcome (WaxTablets.wipe rack "Varro")))) (taskId := some 5)
  |>.addTest "a tablet that is wiped twice" (do
      return assertEqual (.error "no tablet for Ilva" : Except String Nat) ((← IO.FS.withTempDir fun rack => do IO.FS.writeFile (rack / "ilva.txt") "1618\n"; let _ ← WaxTablets.wipe rack "Ilva"; outcome (WaxTablets.wipe rack "Ilva")))) (taskId := some 5)
  |>.addTest "an empty tablet has no codes" (do
      return assertEqual (.ok 0 : Except String Nat) ((← IO.FS.withTempDir fun rack => do IO.FS.writeFile (rack / "brann.txt") ""; outcome (WaxTablets.wipe rack "Brann")))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [waxTabletsTests]
