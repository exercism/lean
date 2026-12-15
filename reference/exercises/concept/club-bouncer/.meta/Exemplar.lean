namespace ClubBouncer

abbrev Age := { n : Nat // n ≤ 130 }

/-- The entry fee for every real age, from `0` to `130`. -/
def fees : Vector Nat 131 :=
  Vector.ofFn fun i =>
    if i.val < 18 then 0 else if i.val ≤ 25 then 10 else if i.val < 65 then 20 else 5

def mkAge (n : Nat) : Option Age :=
  if h : n ≤ 130 then some ⟨n, h⟩ else none

def isAdult (age : Age) : Bool :=
  age.val ≥ 18

def birthday (age : Age) : Option Age :=
  mkAge (age.val + 1)

def admit (guests : List (String × Nat)) : List String :=
  guests.filterMap (fun (name, typed) =>
    match mkAge typed with
    | some age => if isAdult age then some name else none
    | none => none)

def entryFee (age : Age) : Nat :=
  fees[age.val]'(Nat.lt_succ_of_le age.property)

end ClubBouncer
