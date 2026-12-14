namespace VectorArcade

structure Vec2 where
  x : Int
  y : Int
  deriving Repr, BEq

instance : Add Vec2 where
  add a b := { x := a.x + b.x, y := a.y + b.y }

instance : Sub Vec2 where
  sub a b := { x := a.x - b.x, y := a.y - b.y }

instance : Neg Vec2 where
  neg v := { x := -v.x, y := -v.y }

instance : HMul Nat Vec2 Vec2 where
  hMul k v := { x := k * v.x, y := k * v.y }

instance : OfNat Vec2 0 where
  ofNat := { x := 0, y := 0 }

def trajectory (start velocity : Vec2) (steps : Nat) : List Vec2 :=
  (List.range (steps + 1)).map (fun k => start + k * velocity)

def distance (a b : Vec2) : Nat :=
  let d := a - b
  d.x.natAbs + d.y.natAbs

end VectorArcade
