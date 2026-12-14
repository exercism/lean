namespace GardenPlots

inductive Plot where
  | rectangle (width length : Nat)
  | square (side : Nat)
  | lShape (outer cutOut : Nat)
  deriving Repr, BEq

def area (plot : Plot) : Nat :=
  match plot with
  | .rectangle width length => width * length
  | .square side => side * side
  | .lShape outer cutOut => outer * outer - cutOut * cutOut

def fenceLength (plot : Plot) : Nat :=
  match plot with
  | .rectangle width length => 2 * (width + length)
  | .square side => 4 * side
  | .lShape outer _ => 4 * outer

def resize (plot : Plot) (factor : Nat) : Plot :=
  match plot with
  | .rectangle width length => .rectangle (width * factor) (length * factor)
  | .square side => .square (side * factor)
  | .lShape outer cutOut => .lShape (outer * factor) (cutOut * factor)

def largerPlot (a b : Plot) : Plot :=
  if area b > area a then b else a

end GardenPlots
