namespace ClubBouncer

abbrev Age := { n : Nat // n ≤ 130 }

/-- The entry fee for every real age, from `0` to `130`. -/
def fees : Vector Nat 131 :=
  Vector.ofFn fun i =>
    if i.val < 18 then 0 else if i.val ≤ 25 then 10 else if i.val < 65 then 20 else 5

/-- Returns `n` as an age, if it is a real age. -/
def mkAge (n : Nat) : Option Age :=
  sorry --remove this line and implement the function

/-- Returns whether `age` is the age of an adult. -/
def isAdult (age : Age) : Bool :=
  sorry --remove this line and implement the function

/-- Returns `age` one year later, if it is still a real age. -/
def birthday (age : Age) : Option Age :=
  sorry --remove this line and implement the function

/-- Returns the names of the adult guests in `guests` with a real age. -/
def admit (guests : List (String × Nat)) : List String :=
  sorry --remove this line and implement the function

/-- Returns the entry fee for `age`. -/
def entryFee (age : Age) : Nat :=
  sorry --remove this line and implement the function

end ClubBouncer
