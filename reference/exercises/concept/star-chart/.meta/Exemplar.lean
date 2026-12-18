namespace StarChart

def moveBy (point : Int × Int) (dx dy : Int) : Int × Int :=
  let (x, y) := point
  (x + dx, y + dy)

def distanceSquared (a b : Int × Int) : Int :=
  let dx := a.1 - b.1
  let dy := a.2 - b.2
  dx * dx + dy * dy

def axisName (point : Int × Int) : String :=
  match point with
  | (0, 0) => "origin"
  | (_, 0) => "x-axis"
  | (0, _) => "y-axis"
  | _ => "none"

def closerStar (here : Int × Int) (a b : String × Int × Int) : String × Int :=
  let (nameA, xA, yA) := a
  let (nameB, xB, yB) := b
  let distanceA := distanceSquared here (xA, yA)
  let distanceB := distanceSquared here (xB, yB)
  if distanceB < distanceA then (nameB, distanceB) else (nameA, distanceA)

end StarChart
