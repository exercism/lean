namespace OrgChart

inductive Team where
  | nobody
  | person (name : String) (salary : Nat) (left right : Team)
  deriving Repr, BEq

def headcount : Team → Nat
  | .nobody => 0
  | .person _ _ left right => 1 + headcount left + headcount right

def levels : Team → Nat
  | .nobody => 0
  | .person _ _ left right =>
    let l := levels left
    let r := levels right
    1 + (if l > r then l else r)

def payroll : Team → Nat
  | .nobody => 0
  | .person _ salary left right => salary + payroll left + payroll right

def names : Team → List String
  | .nobody => []
  | .person name _ left right => name :: (names left ++ names right)

def giveRaise (amount : Nat) : Team → Team
  | .nobody => .nobody
  | .person name salary left right => .person name (salary + amount) (giveRaise amount left) (giveRaise amount right)

end OrgChart
