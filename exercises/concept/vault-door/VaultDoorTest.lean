import LeanTest
import VaultDoor

open LeanTest

instance [BEq ε] [BEq α] : BEq (Except ε α) where
  beq
    | .ok a, .ok b => a == b
    | .error a, .error b => a == b
    | _, _ => false

/-- Runs `action` with `input` as the standard input, and returns what it printed and its result. -/
def runWith (input : String) (action : IO α) : IO (String × α) := do
  let buffer ← IO.mkRef { data := input.toUTF8 }
  IO.FS.withIsolatedStreams (IO.withStdin (IO.FS.Stream.ofBuffer buffer) action)

/-- Runs `action`, and returns its result, or the message of its error. -/
def outcome (action : IO α) : IO (Except String α) := do
  try return .ok (← action) catch e => return .error (toString e)

def vaultDoorTests : TestSuite :=
  (TestSuite.empty "VaultDoor")
  |>.addTest "the right code" (do
      return assertEqual (("", (.ok () : Except String Unit))) ((← runWith "" (outcome (VaultDoor.checkCode "1234" "1234"))))) (taskId := some 1)
  |>.addTest "a wrong code" (do
      return assertEqual (("", (.error "wrong code" : Except String Unit))) ((← runWith "" (outcome (VaultDoor.checkCode "1234" "9999"))))) (taskId := some 1)
  |>.addTest "a code that is almost right" (do
      return assertEqual (("", (.error "wrong code" : Except String Unit))) ((← runWith "" (outcome (VaultDoor.checkCode "1234" "1235"))))) (taskId := some 1)
  |>.addTest "opening the vault with the right code" (do
      return assertEqual (("", (.ok "vault open" : Except String String))) ((← runWith "" (outcome (VaultDoor.openVault "1234" "1234"))))) (taskId := some 2)
  |>.addTest "opening the vault with a wrong code" (do
      return assertEqual (("", (.ok "access denied: wrong code" : Except String String))) ((← runWith "" (outcome (VaultDoor.openVault "1234" "9999"))))) (taskId := some 2)
  |>.addTest "the second code is right" (do
      return assertEqual (("Trying 1111\nTrying 1234\nDoor closed\n", (.ok true : Except String Bool))) ((← runWith "" (outcome (VaultDoor.attempt "1234" ["1111", "1234"]))))) (taskId := some 3)
  |>.addTest "three wrong codes" (do
      return assertEqual (("Trying 1\nTrying 2\nTrying 3\nDoor closed\n", (.error "vault locked" : Except String Bool))) ((← runWith "" (outcome (VaultDoor.attempt "1234" ["1", "2", "3", "1234"]))))) (taskId := some 3)
  |>.addTest "the third wrong code is the last one" (do
      return assertEqual (("Trying 1\nTrying 2\nTrying 3\nDoor closed\n", (.error "vault locked" : Except String Bool))) ((← runWith "" (outcome (VaultDoor.attempt "1234" ["1", "2", "3"]))))) (taskId := some 3)
  |>.addTest "the codes run out" (do
      return assertEqual (("Trying 1\nTrying 2\nDoor closed\n", (.ok false : Except String Bool))) ((← runWith "" (outcome (VaultDoor.attempt "1234" ["1", "2"]))))) (taskId := some 3)
  |>.addTest "no codes" (do
      return assertEqual (("Door closed\n", (.ok false : Except String Bool))) ((← runWith "" (outcome (VaultDoor.attempt "1234" []))))) (taskId := some 3)
  |>.addTest "the third code is right" (do
      return assertEqual (("Trying 1\nTrying 2\nTrying 1234\nDoor closed\n", (.ok true : Except String Bool))) ((← runWith "" (outcome (VaultDoor.attempt "1234" ["1", "2", "1234", "4"]))))) (taskId := some 3)
  |>.addTest "a code with spaces" (do
      return assertEqual ((Except.ok "1234" : Except String String)) (VaultDoor.validateCode " 1234 ")) (taskId := some 4)
  |>.addTest "a letter" (do
      return assertEqual ((Except.error "a code has four digits" : Except String String)) (VaultDoor.validateCode "12a4")) (taskId := some 4)
  |>.addTest "too short" (do
      return assertEqual ((Except.error "a code has four digits" : Except String String)) (VaultDoor.validateCode "123")) (taskId := some 4)
  |>.addTest "too long" (do
      return assertEqual ((Except.error "a code has four digits" : Except String String)) (VaultDoor.validateCode "12345")) (taskId := some 4)
  |>.addTest "an empty code" (do
      return assertEqual ((Except.error "a code has four digits" : Except String String)) (VaultDoor.validateCode "")) (taskId := some 4)
  |>.addTest "entering the right code" (do
      return assertEqual (("", (.ok "vault open" : Except String String))) ((← runWith "1234\n" (outcome (VaultDoor.enterCode "1234"))))) (taskId := some 5)
  |>.addTest "entering a wrong code" (do
      return assertEqual (("", (.ok "access denied: wrong code" : Except String String))) ((← runWith "9999\n" (outcome (VaultDoor.enterCode "1234"))))) (taskId := some 5)
  |>.addTest "an invalid code" (do
      return assertEqual (("", (.error "a code has four digits" : Except String String))) ((← runWith "12\n" (outcome (VaultDoor.enterCode "1234"))))) (taskId := some 5)
  |>.addTest "entering a code with spaces" (do
      return assertEqual (("", (.ok "vault open" : Except String String))) ((← runWith " 1234 \n" (outcome (VaultDoor.enterCode "1234"))))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [vaultDoorTests]
