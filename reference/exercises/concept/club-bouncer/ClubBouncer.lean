namespace ClubBouncer

abbrev Age := { n : Nat // n ≤ 130 }

/- Returns `n` as an age, if it is a real age. -/
def mkAge (n : Nat) : Option Age :=
  sorry -- replace `sorry` with your implementation

/- Returns whether `age` is the age of an adult. -/
def isAdult (age : Age) : Bool :=
  sorry -- replace `sorry` with your implementation

/- Returns `age` one year later, if it is still a real age. -/
def birthday (age : Age) : Option Age :=
  sorry -- replace `sorry` with your implementation

/- Returns the names of the adult guests in `guests` with a real age. -/
def admit (guests : List (String × Nat)) : List String :=
  sorry -- replace `sorry` with your implementation

end ClubBouncer
