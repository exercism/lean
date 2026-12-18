namespace ExpeditionRoster

-- Define the `Member` structure here, with the fields `name`, `rank`, `stamina` and `coins`.

/-- Returns a new member called `name`. -/
def enlist (name : String) : Member :=
  sorry --remove this line and implement the function

/-- Returns the member after a hard day.
   Arguments:
   1. `member`: the member who had the hard day
   2. `amount`: the stamina the day cost
-/
def tire (member : Member) (amount : Nat) : Member :=
  sorry --remove this line and implement the function

/-- Returns `member` after a promotion. -/
def promote (member : Member) : Member :=
  sorry --remove this line and implement the function

/-- Returns `member` after trying to buy a tonic. -/
def buyTonic (member : Member) : Member :=
  sorry --remove this line and implement the function

end ExpeditionRoster
