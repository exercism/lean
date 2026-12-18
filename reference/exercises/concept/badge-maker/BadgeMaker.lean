namespace BadgeMaker

/-- Returns the name as shown on a badge.
   Arguments:
   1. `first`: the first name
   2. `last`: the last name
-/
def displayName (first last : String) : String :=
  sorry --remove this line and implement the function

/-- Returns the role as shown on a badge, using `ATTENDEE` for an empty role. -/
def roleLabel (role : String) : String :=
  sorry --remove this line and implement the function

/-- Returns the full badge line.
   Arguments:
   1. `first`: the first name
   2. `last`: the last name
   3. `role`: the role, which may be empty
   4. `number`: the badge number
-/
def badgeLine (first last role : String) (number : Nat) : String :=
  sorry --remove this line and implement the function

/-- Returns whether the badge line has at most 30 characters.
   Arguments:
   1. `first`: the first name
   2. `last`: the last name
   3. `role`: the role, which may be empty
   4. `number`: the badge number
-/
def fitsOnBadge (first last role : String) (number : Nat) : Bool :=
  sorry --remove this line and implement the function

end BadgeMaker
