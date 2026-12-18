namespace VectorArcade

structure Vec2 where
  x : Int
  y : Int
  deriving Repr, BEq

-- Define the `Add` and `Sub` instances for `Vec2` here.

-- Define the `Neg` instance for `Vec2` here.

-- Define the `HMul Nat Vec2 Vec2` instance here.

-- Define the `OfNat Vec2 0` instance here.

/-- Returns the positions of a sprite, from the start to the last step.
   Arguments:
   1. `start`: the starting position
   2. `velocity`: the velocity, added at every step
   3. `steps`: the number of steps
-/
def trajectory (start velocity : Vec2) (steps : Nat) : List Vec2 :=
  sorry --remove this line and implement the function

/-- Returns the grid distance between two positions.
   Arguments:
   1. `a`: the first position
   2. `b`: the second position
-/
def distance (a b : Vec2) : Nat :=
  sorry --remove this line and implement the function

end VectorArcade
