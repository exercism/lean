namespace OrgChart

inductive Team where
  | nobody
  | person (name : String) (salary : Nat) (left right : Team)
  deriving Repr, BEq

/- Returns how many people are in `team`. -/
def headcount (team : Team) : Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns the number of levels in `team`. -/
def levels (team : Team) : Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns the sum of the salaries of all people in `team`. -/
def payroll (team : Team) : Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns the names of all people in `team`, managers first. -/
def names (team : Team) : List String :=
  sorry -- replace `sorry` with your implementation

/- Returns the team with an amount added to everyone's salary.
   Arguments:
   1. `amount`: the raise
   2. `team`: the team
-/
def giveRaise (amount : Nat) (team : Team) : Team :=
  sorry -- replace `sorry` with your implementation

end OrgChart
