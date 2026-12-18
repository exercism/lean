namespace RobotVacuum

inductive Direction where
  | north
  | south
  | east
  | west
  deriving Repr, BEq

structure Robot where
  x : Int
  y : Int
  battery : Nat
  deriving Repr, BEq

/-- Returns `robot` after charging its battery by 20, up to 100. -/
def Robot.charge (robot : Robot) : Robot :=
  sorry --remove this line and implement the function

/-- Returns the opposite of `direction`. -/
def Direction.opposite (direction : Direction) : Direction :=
  sorry --remove this line and implement the function

/-- Returns the robot after trying to move one square.
   Arguments:
   1. `robot`: the robot
   2. `direction`: the direction to move in
-/
def Robot.move (robot : Robot) (direction : Direction) : Robot :=
  sorry --remove this line and implement the function

-- Define `cleanSquare` here, in a `namespace Robot … end Robot` block.

end RobotVacuum
