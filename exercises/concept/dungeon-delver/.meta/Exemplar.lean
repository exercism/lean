namespace DungeonDelver

def roomBehind (door : Nat) : Option Nat :=
  match door with
  | 1 => some 3
  | 2 => some 4
  | 3 => some 7
  | _ => none

def treasureIn (room : Nat) : Option Nat :=
  match room with
  | 1 => some 50
  | 3 => some 120
  | 7 => some 5
  | _ => none

def mapNote (room : Nat) : String :=
  match treasureIn room with
  | some gold => s!"room {room}: {gold} gold"
  | none => s!"room {room}: empty"

def goldOrZero (room : Nat) : Nat :=
  (treasureIn room).getD 0

def withCharm (room : Nat) : Option Nat :=
  (treasureIn room).map (· * 2)

def treasureBehind (door : Nat) : Option Nat :=
  (roomBehind door).bind treasureIn

def firstTreasure (a b : Nat) : Option Nat :=
  treasureIn a <|> treasureIn b

end DungeonDelver
