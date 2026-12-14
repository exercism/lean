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

/- Returns `robot` after charging its battery by 20, up to 100. -/
def Robot.charge (robot : Robot) : Robot :=
  sorry -- replace `sorry` with your implementation

/- Returns the opposite of `direction`. -/
def Direction.opposite (direction : Direction) : Direction :=
  sorry -- replace `sorry` with your implementation

/- Returns the robot after trying to move one square.
   Arguments:
   1. `robot`: the robot
   2. `direction`: the direction to move in
-/
def Robot.move (robot : Robot) (direction : Direction) : Robot :=
  sorry -- replace `sorry` with your implementation

/- Returns `robot` after moving north, east, south and west. -/
def Robot.cleanSquare (robot : Robot) : Robot :=
  sorry -- replace `sorry` with your implementation

end RobotVacuum
