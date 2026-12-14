namespace CinemaSeats

/- Returns whether a seat is taken or free.
   Arguments:
   1. `row`: the row of seats
   2. `i`: the seat number
-/
def seatAt (row : Array Bool) (i : Nat) : String :=
  sorry -- replace `sorry` with your implementation

/- Returns the row with a seat taken.
   Arguments:
   1. `row`: the row of seats
   2. `i`: the seat number
-/
def book (row : Array Bool) (i : Nat) : Array Bool :=
  sorry -- replace `sorry` with your implementation

/- Returns how many seats in `row` are free. -/
def freeSeats (row : Array Bool) : Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns the free seat in `row` closest to the middle, if there is one. -/
def bestFreeSeat (row : Array Bool) : Option Nat :=
  sorry -- replace `sorry` with your implementation

end CinemaSeats
