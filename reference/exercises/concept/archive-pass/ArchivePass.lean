namespace ArchivePass

structure Pass where
  name : String
  age : Nat
  mark : String
  deriving Repr, BEq

/-- Returns the age written in the age field, or an error. -/
def validateAge (input : String) : Except String Nat :=
  sorry --remove this line and implement the function

/-- Returns the name written in the name field, or an error. -/
def validateName (input : String) : Except String String :=
  sorry --remove this line and implement the function

/-- Returns the pass, or the first error.
   Arguments:
   1. `name`: the text of the name field
   2. `age`: the text of the age field
   3. `mark`: the text of the mark field
-/
def validatePass (name age mark : String) : Except String Pass :=
  sorry --remove this line and implement the function

/-- Returns the checked passes if every pass in `passes` is valid, or the first error otherwise. -/
def validateAll (passes : List (String × String × String)) : Except String (List Pass) :=
  sorry --remove this line and implement the function

end ArchivePass
