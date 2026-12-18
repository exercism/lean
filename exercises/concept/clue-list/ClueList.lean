namespace ClueList

/-- Returns `leads` with `lead` added to the front, unless it is already on the list.
   Arguments:
   1. `lead`: the lead to add
   2. `leads`: the list of leads
-/
def addLead (lead : String) (leads : List String) : List String :=
  sorry --remove this line and implement the function

/-- Returns the first lead on `leads`, or "nothing to follow". -/
def nextLead (leads : List String) : String :=
  sorry --remove this line and implement the function

/-- Returns a short summary of `leads`. -/
def describe (leads : List String) : String :=
  sorry --remove this line and implement the function

/-- Returns the leads that the advance party takes, and the leads left on the list.
   Arguments:
   1. `leads`: the list of leads
   2. `partySize`: how many leads the advance party takes
-/
def splitForParty (leads : List String) (partySize : Nat) : List String × List String :=
  sorry --remove this line and implement the function

/-- Returns the lead with the given number on `leads`, counting from 1, or "no such lead". -/
def leadAt (leads : List String) (number : Nat) : String :=
  sorry --remove this line and implement the function

end ClueList
