namespace ClueList

def addLead (lead : String) (leads : List String) : List String :=
  if leads.contains lead then leads else lead :: leads

def nextLead (leads : List String) : String :=
  leads.head?.getD "nothing to follow"

def describe (leads : List String) : String :=
  match leads with
  | [] => "empty"
  | [x] => s!"only {x}"
  | [x, y] => s!"{x} and {y}"
  | x :: rest => s!"{x} and {rest.length} more"

def splitForParty (leads : List String) (partySize : Nat) : List String × List String :=
  (leads.take partySize, leads.drop partySize)

def leadAt (leads : List String) (number : Nat) : String :=
  leads[number - 1]?.getD "no such lead"

end ClueList
