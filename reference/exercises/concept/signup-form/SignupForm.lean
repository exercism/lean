namespace SignupForm

structure Form where
  name : String
  age : Nat
  email : String
  deriving Repr, BEq

/-- Returns the age typed in the age field, or an error. -/
def validateAge (input : String) : Except String Nat :=
  sorry --remove this line and implement the function

/-- Returns the name typed in the name field, or an error. -/
def validateName (input : String) : Except String String :=
  sorry --remove this line and implement the function

/-- Returns the form, or the first error.
   Arguments:
   1. `name`: the text of the name field
   2. `age`: the text of the age field
   3. `email`: the text of the email field
-/
def validateForm (name age email : String) : Except String Form :=
  sorry --remove this line and implement the function

/-- Returns the checked forms if every form in `forms` is valid, or the first error otherwise. -/
def validateAll (forms : List (String × String × String)) : Except String (List Form) :=
  sorry --remove this line and implement the function

end SignupForm
