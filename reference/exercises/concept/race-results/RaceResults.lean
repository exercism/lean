namespace RaceResults

structure Runner where
  name : String
  time : Nat
  deriving Repr

/- Returns which of two runners is ahead.
   Arguments:
   1. `a`: the first runner
   2. `b`: the second runner
-/
def compareRunners (a b : Runner) : Ordering :=
  sorry -- replace `sorry` with your implementation

/- Returns the three best times in `times`, from the best. -/
def podium (times : List Nat) : List Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns the names of `runners`, from the first to the last. -/
def rankRunners (runners : List Runner) : List String :=
  sorry -- replace `sorry` with your implementation

/- Returns the place of a runner, if there is one.
   Arguments:
   1. `runners`: the runners of the race
   2. `name`: the name of the runner
-/
def place (runners : List Runner) (name : String) : Option Nat :=
  sorry -- replace `sorry` with your implementation

end RaceResults
