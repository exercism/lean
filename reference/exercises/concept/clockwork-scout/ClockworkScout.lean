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

/-- Returns `scout` after winding its spring by 20, up to 100. -/
def Scout.wind (scout : Scout) : Scout :=
  sorry --remove this line and implement the function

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

-- Define `circlePillar` here, in a `namespace Scout … end Scout` block.

end ClockworkScout
