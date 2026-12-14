namespace ClubBouncer

abbrev Age := { n : Nat // n ≤ 130 }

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

end ClubBouncer
