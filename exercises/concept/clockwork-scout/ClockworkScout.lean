namespace ClockworkScout

inductive Direction where
  | north
  | south
  | east
  | west
  deriving Repr, BEq

structure Scout where
  x : Int
  y : Int
  spring : Nat
  deriving Repr, BEq

-- Define `wind` here, in a `namespace Scout … end Scout` block.

/-- Returns the opposite of `direction`. -/
def Direction.opposite (direction : Direction) : Direction :=
  sorry --remove this line and implement the function

/-- Returns the scout after trying to move one square.
   Arguments:
   1. `scout`: the scout
   2. `direction`: the direction to move in
-/
def Scout.move (scout : Scout) (direction : Direction) : Scout :=
  sorry --remove this line and implement the function

/-- Returns `scout` after it has moved north, east, south and west. -/
def Scout.circlePillar (scout : Scout) : Scout :=
  sorry --remove this line and implement the function

end ClockworkScout
