namespace CinemaSeats

/-- Returns whether a seat is taken or free.
   Arguments:
   1. `row`: the row of seats
   2. `i`: the seat number
-/
def seatAt (row : Array Bool) (i : Nat) : String :=
  sorry --remove this line and implement the function

/-- Returns the row with a seat taken.
   Arguments:
   1. `row`: the row of seats
   2. `i`: the seat number
-/
def book (row : Array Bool) (i : Nat) : Array Bool :=
  sorry --remove this line and implement the function

/-- Returns how many seats in `row` are free. -/
def freeSeats (row : Array Bool) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the free seat in `row` closest to the middle, if there is one. -/
def bestFreeSeat (row : Array Bool) : Option Nat :=
  sorry --remove this line and implement the function

end CinemaSeats
