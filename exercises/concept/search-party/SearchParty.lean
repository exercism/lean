namespace SearchParty

/-- Starts the search of a gallery: a task that counts the niches that are not `"empty"`. -/
def survey (gallery : List String) : Task Nat :=
  sorry --remove this line and implement the function

/-- Searches every gallery in a task of its own, and returns the counts in the order of the list. -/
def surveyAll (galleries : List (List String)) : List Nat :=
  sorry --remove this line and implement the function

/-- Builds the line for Sefa's notes, without waiting for the searcher.
   Arguments:
   1. `searcher`: the name of the searcher
   2. `count`: the task that gives the number of things that the searcher found
-/
def report (searcher : String) (count : Task Nat) : Task String :=
  sorry --remove this line and implement the function

/-- Runs every searcher in a task of its own, and returns their words in the order of the list. -/
def muster (searchers : List (IO String)) : IO (List String) :=
  sorry --remove this line and implement the function

/-- Returns the names of the searchers whose task has not finished yet. -/
def stragglers (crew : List (String × Task α)) : IO (List String) :=
  sorry --remove this line and implement the function

end SearchParty
