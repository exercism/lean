namespace StarChart

abbrev Position := Int × Int
abbrev Star := String × Position

/-- Returns the position after moving.
   Arguments:
   1. `point`: the starting position
   2. `dx`: the horizontal step
   3. `dy`: the vertical step
-/
def moveBy (point : Position) (dx dy : Int) : Position :=
  sorry --remove this line and implement the function

/-- Returns the squared distance between two positions.
   Arguments:
   1. `a`: the first position
   2. `b`: the second position
-/
def distanceSquared (a b : Position) : Int :=
  sorry --remove this line and implement the function

/-- Returns "origin", "x-axis", "y-axis" or "none", depending on where `point` is. -/
def axisName (point : Position) : String :=
  sorry --remove this line and implement the function

/-- Returns the name and the squared distance of the star closer to `here`.
   Arguments:
   1. `here`: your position
   2. `a`: the first star, as a name and a position
   3. `b`: the second star, as a name and a position
-/
def closerStar (here : Position) (a b : Star) : String × Int :=
  sorry --remove this line and implement the function

end StarChart
