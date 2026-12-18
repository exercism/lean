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

def Robot.charge (robot : Robot) : Robot :=
  let battery := robot.battery + 20
  { robot with battery := if battery > 100 then 100 else battery }

def Direction.opposite (direction : Direction) : Direction :=
  match direction with
  | .north => .south
  | .south => .north
  | .east => .west
  | .west => .east

def Robot.move (robot : Robot) (direction : Direction) : Robot :=
  if robot.battery < 5 then robot
  else
    let moved :=
      match direction with
      | .north => { robot with y := robot.y + 1 }
      | .south => { robot with y := robot.y - 1 }
      | .east => { robot with x := robot.x + 1 }
      | .west => { robot with x := robot.x - 1 }
    { moved with battery := robot.battery - 5 }

namespace Robot

def cleanSquare (robot : Robot) : Robot :=
  robot
  |>.move .north
  |>.move .east
  |>.move .south
  |>.move .west

end Robot

end RobotVacuum
