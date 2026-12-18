namespace RuinChambers

inductive Chamber where
  | rectangle (width length : Nat)
  | square (side : Nat)
  | lShape (outer cutOut : Nat)
  deriving Repr, BEq

def area (chamber : Chamber) : Nat :=
  match chamber with
  | .rectangle width length => width * length
  | .square side => side * side
  | .lShape outer cutOut => outer * outer - cutOut * cutOut

def wallLength (chamber : Chamber) : Nat :=
  match chamber with
  | .rectangle width length => 2 * (width + length)
  | .square side => 4 * side
  | .lShape outer _ => 4 * outer

def rescale (chamber : Chamber) (factor : Nat) : Chamber :=
  match chamber with
  | .rectangle width length => .rectangle (width * factor) (length * factor)
  | .square side => .square (side * factor)
  | .lShape outer cutOut => .lShape (outer * factor) (cutOut * factor)

def largerChamber (a b : Chamber) : Chamber :=
  if area b > area a then b else a

end RuinChambers
