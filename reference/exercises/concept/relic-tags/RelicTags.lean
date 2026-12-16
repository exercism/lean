namespace RelicTags

/-- Returns the number of the next tag, and moves the stamp on. -/
def nextTag : StateM Nat Nat :=
  sorry --remove this line and implement the function

/-- Stamps `count` tags, and returns their numbers. -/
def issueTags (count : Nat) : StateM Nat (List Nat) :=
  sorry --remove this line and implement the function

/-- Gives each find in `names` a tag, and returns their labels. -/
def labelFinds (names : List String) : StateM Nat (List String) :=
  sorry --remove this line and implement the function

/-- Returns the labels of the day's finds, and the number of the next tag.
   Arguments:
   1. `start`: the number of the first tag of the day
   2. `names`: the names of the day's finds
-/
def runDay (start : Nat) (names : List String) : List String × Nat :=
  sorry --remove this line and implement the function

end RelicTags
