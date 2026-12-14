namespace DungeonDelver

/- Returns the room where the key of `door` is hidden, or `none` when nobody knows. -/
def keyRoom (door : Nat) : Option Nat :=
  match door with
  | 1 => some 3
  | 2 => some 4
  | 3 => some 7
  | _ => none

/- Returns the gold in `room`, or `none` for an empty room. -/
def treasureIn (room : Nat) : Option Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns the gold in `room`, or 0 for an empty room. -/
def goldOrZero (room : Nat) : Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns the gold found in `room` with a lucky charm. -/
def withCharm (room : Nat) : Option Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns the gold found behind `door`. -/
def treasureBehind (door : Nat) : Option Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns the gold found by searching room `a`, and then room `b` if `a` is empty.
   Arguments:
   1. `a`: the first room to search
   2. `b`: the second room to search
-/
def firstTreasure (a b : Nat) : Option Nat :=
  sorry -- replace `sorry` with your implementation

end DungeonDelver
