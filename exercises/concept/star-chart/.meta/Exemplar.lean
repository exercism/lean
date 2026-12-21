namespace StarChart

abbrev Position := Int × Int
abbrev Star := String × Position

def moveBy (point : Position) (dx dy : Int) : Position :=
  let (x, y) := point
  (x + dx, y + dy)

def distanceSquared (a b : Position) : Int :=
  let dx := a.1 - b.1
  let dy := a.2 - b.2
  dx * dx + dy * dy

def axisName (point : Position) : String :=
  match point with
  | (0, 0) => "origin"
  | (_, 0) => "x-axis"
  | (0, _) => "y-axis"
  | _ => "none"

def closerStar (here : Position) (a b : Star) : String × Int :=
  let (nameA, xA, yA) := a
  let (nameB, xB, yB) := b
  let distanceA := distanceSquared here (xA, yA)
  let distanceB := distanceSquared here (xB, yB)
  if distanceB < distanceA then (nameB, distanceB) else (nameA, distanceA)

end StarChart
