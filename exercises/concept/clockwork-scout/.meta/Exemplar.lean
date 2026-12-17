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

namespace Scout

def wind (scout : Scout) : Scout :=
  let spring := scout.spring + 20
  { scout with spring := if spring > 100 then 100 else spring }

end Scout

def Direction.opposite (direction : Direction) : Direction :=
  match direction with
  | .north => .south
  | .south => .north
  | .east => .west
  | .west => .east

def Scout.move (scout : Scout) (direction : Direction) : Scout :=
  if scout.spring < 5 then scout
  else
    let moved :=
      match direction with
      | .north => { scout with y := scout.y + 1 }
      | .south => { scout with y := scout.y - 1 }
      | .east => { scout with x := scout.x + 1 }
      | .west => { scout with x := scout.x - 1 }
    { moved with spring := scout.spring - 5 }

def Scout.circlePillar (scout : Scout) : Scout :=
  scout
  |>.move .north
  |>.move .east
  |>.move .south
  |>.move .west

end ClockworkScout
