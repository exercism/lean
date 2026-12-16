namespace DeadReckoning

structure Vec2 where
  x : Int
  y : Int
  deriving Repr, BEq

-- Define the `Add` and `Sub` instances for `Vec2` here.

-- Define the `Neg` instance for `Vec2` here.

-- Define the `HMul Nat Vec2 Vec2` instance here.

-- Define the `OfNat Vec2 0` instance here.

/-- Returns the positions on a course, from the start to the position after the last stride.
   Arguments:
   1. `start`: the starting position
   2. `stride`: the stride, added to the position each time
   3. `strides`: the number of strides
-/
def course (start stride : Vec2) (strides : Nat) : List Vec2 :=
  sorry --remove this line and implement the function

/-- Returns the grid distance between two positions.
   Arguments:
   1. `a`: the first position
   2. `b`: the second position
-/
def distance (a b : Vec2) : Nat :=
  sorry --remove this line and implement the function

end DeadReckoning
