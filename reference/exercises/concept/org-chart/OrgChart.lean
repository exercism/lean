namespace OrgChart

-- Define the `Team` type here, with the constructors `nobody` and `person`.

/-- Returns how many people are in `team`. -/
def headcount (team : Team) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the number of levels in `team`. -/
def levels (team : Team) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the sum of the salaries of all people in `team`. -/
def payroll (team : Team) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the names of all people in `team`, managers first. -/
def names (team : Team) : List String :=
  sorry --remove this line and implement the function

/-- Returns the team with an amount added to everyone's salary.
   Arguments:
   1. `amount`: the raise
   2. `team`: the team
-/
def giveRaise (amount : Nat) (team : Team) : Team :=
  sorry --remove this line and implement the function

end OrgChart
