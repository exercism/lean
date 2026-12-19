import LeanTest
import ArchivePass

open LeanTest

instance [BEq ε] [BEq α] : BEq (Except ε α) where
  beq
    | .ok a, .ok b => a == b
    | .error a, .error b => a == b
    | _, _ => false

def archivePassTests : TestSuite :=
  (TestSuite.empty "ArchivePass")
  |>.addTest "a valid age" (do
      return assertEqual ((Except.ok 15 : Except String Nat)) (ArchivePass.validateAge "15")) (taskId := some 1)
  |>.addTest "not a number" (do
      return assertEqual ((Except.error "age must be a number" : Except String Nat)) (ArchivePass.validateAge "abc")) (taskId := some 1)
  |>.addTest "too young" (do
      return assertEqual ((Except.error "age must be between 13 and 120" : Except String Nat)) (ArchivePass.validateAge "9")) (taskId := some 1)
  |>.addTest "the youngest age" (do
      return assertEqual ((Except.ok 13 : Except String Nat)) (ArchivePass.validateAge "13")) (taskId := some 1)
  |>.addTest "the oldest age" (do
      return assertEqual ((Except.ok 120 : Except String Nat)) (ArchivePass.validateAge "120")) (taskId := some 1)
  |>.addTest "too old" (do
      return assertEqual ((Except.error "age must be between 13 and 120" : Except String Nat)) (ArchivePass.validateAge "121")) (taskId := some 1)
  |>.addTest "an empty field" (do
      return assertEqual ((Except.error "age must be a number" : Except String Nat)) (ArchivePass.validateAge "")) (taskId := some 1)
  |>.addTest "a name with spaces around it" (do
      return assertEqual ((Except.ok "Sefa Orrin" : Except String String)) (ArchivePass.validateName "  Sefa Orrin ")) (taskId := some 2)
  |>.addTest "only spaces" (do
      return assertEqual ((Except.error "name must not be empty" : Except String String)) (ArchivePass.validateName "   ")) (taskId := some 2)
  |>.addTest "an empty name" (do
      return assertEqual ((Except.error "name must not be empty" : Except String String)) (ArchivePass.validateName "")) (taskId := some 2)
  |>.addTest "digits" (do
      return assertEqual ((Except.error "name must contain only letters and spaces" : Except String String)) (ArchivePass.validateName "T0bin")) (taskId := some 2)
  |>.addTest "a single name" (do
      return assertEqual ((Except.ok "Tobin" : Except String String)) (ArchivePass.validateName "Tobin")) (taskId := some 2)
  |>.addTest "a valid pass" (do
      return assertEqual ((Except.ok { name := "Sefa", age := 36, mark := "sefa@saltmere" } : Except String ArchivePass.Pass)) (ArchivePass.validatePass "Sefa" "36" "sefa@saltmere")) (taskId := some 3)
  |>.addTest "an invalid age" (do
      return assertEqual ((Except.error "age must be between 13 and 120" : Except String ArchivePass.Pass)) (ArchivePass.validatePass "Sefa" "6" "sefa")) (taskId := some 3)
  |>.addTest "the name is checked first" (do
      return assertEqual ((Except.error "name must not be empty" : Except String ArchivePass.Pass)) (ArchivePass.validatePass "" "abc" "sefa")) (taskId := some 3)
  |>.addTest "an invalid mark" (do
      return assertEqual ((Except.error "mark must contain @" : Except String ArchivePass.Pass)) (ArchivePass.validatePass "Sefa" "36" "sefa.saltmere")) (taskId := some 3)
  |>.addTest "the name is trimmed" (do
      return assertEqual ((Except.ok { name := "Juna Wend", age := 85, mark := "juna@saltmere" } : Except String ArchivePass.Pass)) (ArchivePass.validatePass " Juna Wend " "85" "juna@saltmere")) (taskId := some 3)
  |>.addTest "two valid passs" (do
      return assertEqual ((Except.ok [{ name := "Sefa", age := 36, mark := "sefa@saltmere" }, { name := "Tobin", age := 41, mark := "tobin@saltmere" }] : Except String (List ArchivePass.Pass))) (ArchivePass.validateAll ([("Sefa", "36", "sefa@saltmere"), ("Tobin", "41", "tobin@saltmere")]))) (taskId := some 4)
  |>.addTest "one pass with an invalid mark" (do
      return assertEqual ((Except.error "mark must contain @" : Except String (List ArchivePass.Pass))) (ArchivePass.validateAll ([("Sefa", "36", "sefa@saltmere"), ("Tobin", "41", "tobin")]))) (taskId := some 4)
  |>.addTest "no passs" (do
      return assertEqual ((Except.ok [] : Except String (List ArchivePass.Pass))) (ArchivePass.validateAll (([] : List (String × String × String))))) (taskId := some 4)
  |>.addTest "the first error" (do
      return assertEqual ((Except.error "age must be between 13 and 120" : Except String (List ArchivePass.Pass))) (ArchivePass.validateAll ([("Sefa", "3", "sefa@saltmere"), ("", "41", "tobin")]))) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [archivePassTests]
