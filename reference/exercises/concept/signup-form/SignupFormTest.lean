import LeanTest
import SignupForm

open LeanTest

instance [BEq ε] [BEq α] : BEq (Except ε α) where
  beq
    | .ok a, .ok b => a == b
    | .error a, .error b => a == b
    | _, _ => false

def signupFormTests : TestSuite :=
  (TestSuite.empty "SignupForm")
  |>.addTest "a valid age" (do
      return assertEqual ((Except.ok 15 : Except String Nat)) (SignupForm.validateAge "15")) (taskId := some 1)
  |>.addTest "not a number" (do
      return assertEqual ((Except.error "age must be a number" : Except String Nat)) (SignupForm.validateAge "abc")) (taskId := some 1)
  |>.addTest "too young" (do
      return assertEqual ((Except.error "age must be between 13 and 120" : Except String Nat)) (SignupForm.validateAge "9")) (taskId := some 1)
  |>.addTest "the youngest age" (do
      return assertEqual ((Except.ok 13 : Except String Nat)) (SignupForm.validateAge "13")) (taskId := some 1)
  |>.addTest "the oldest age" (do
      return assertEqual ((Except.ok 120 : Except String Nat)) (SignupForm.validateAge "120")) (taskId := some 1)
  |>.addTest "too old" (do
      return assertEqual ((Except.error "age must be between 13 and 120" : Except String Nat)) (SignupForm.validateAge "121")) (taskId := some 1)
  |>.addTest "an empty field" (do
      return assertEqual ((Except.error "age must be a number" : Except String Nat)) (SignupForm.validateAge "")) (taskId := some 1)
  |>.addTest "a name with spaces around it" (do
      return assertEqual ((Except.ok "Ada Lovelace" : Except String String)) (SignupForm.validateName "  Ada Lovelace ")) (taskId := some 2)
  |>.addTest "only spaces" (do
      return assertEqual ((Except.error "name must not be empty" : Except String String)) (SignupForm.validateName "   ")) (taskId := some 2)
  |>.addTest "an empty name" (do
      return assertEqual ((Except.error "name must not be empty" : Except String String)) (SignupForm.validateName "")) (taskId := some 2)
  |>.addTest "digits" (do
      return assertEqual ((Except.error "name must contain only letters and spaces" : Except String String)) (SignupForm.validateName "R2D2")) (taskId := some 2)
  |>.addTest "a single name" (do
      return assertEqual ((Except.ok "Alan" : Except String String)) (SignupForm.validateName "Alan")) (taskId := some 2)
  |>.addTest "a valid form" (do
      return assertEqual ((Except.ok { name := "Ada", age := 36, email := "ada@example.com" } : Except String SignupForm.Form)) (SignupForm.validateForm "Ada" "36" "ada@example.com")) (taskId := some 3)
  |>.addTest "an invalid age" (do
      return assertEqual ((Except.error "age must be between 13 and 120" : Except String SignupForm.Form)) (SignupForm.validateForm "Ada" "6" "ada")) (taskId := some 3)
  |>.addTest "the name is checked first" (do
      return assertEqual ((Except.error "name must not be empty" : Except String SignupForm.Form)) (SignupForm.validateForm "" "abc" "ada")) (taskId := some 3)
  |>.addTest "an invalid email" (do
      return assertEqual ((Except.error "email must contain @" : Except String SignupForm.Form)) (SignupForm.validateForm "Ada" "36" "ada.example.com")) (taskId := some 3)
  |>.addTest "the name is trimmed" (do
      return assertEqual ((Except.ok { name := "Grace Hopper", age := 85, email := "grace@example.com" } : Except String SignupForm.Form)) (SignupForm.validateForm " Grace Hopper " "85" "grace@example.com")) (taskId := some 3)
  |>.addTest "two valid forms" (do
      return assertEqual ((Except.ok [{ name := "Ada", age := 36, email := "ada@example.com" }, { name := "Alan", age := 41, email := "alan@example.com" }] : Except String (List SignupForm.Form))) (SignupForm.validateAll ([("Ada", "36", "ada@example.com"), ("Alan", "41", "alan@example.com")]))) (taskId := some 4)
  |>.addTest "one form with an invalid email" (do
      return assertEqual ((Except.error "email must contain @" : Except String (List SignupForm.Form))) (SignupForm.validateAll ([("Ada", "36", "ada@example.com"), ("Alan", "41", "alan")]))) (taskId := some 4)
  |>.addTest "no forms" (do
      return assertEqual ((Except.ok [] : Except String (List SignupForm.Form))) (SignupForm.validateAll (([] : List (String × String × String))))) (taskId := some 4)
  |>.addTest "the first error" (do
      return assertEqual ((Except.error "age must be between 13 and 120" : Except String (List SignupForm.Form))) (SignupForm.validateAll ([("Ada", "3", "ada@example.com"), ("", "41", "alan")]))) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [signupFormTests]
