namespace CrystalNiches

def nicheAt (row : Array Bool) (i : Nat) : String :=
  match row[i]? with
  | some true => "full"
  | some false => "empty"
  | none => "no such niche"

def fill (row : Array Bool) (i : Nat) : Array Bool :=
  row.modify i (fun _ => true)

def emptyNiches (row : Array Bool) : Nat :=
  (row.filter (· == false)).size

def bestEmptyNiche (row : Array Bool) : Option Nat := Id.run do
  let middle := row.size / 2
  let distance := fun (i : Nat) => if i < middle then middle - i else i - middle
  let mut best : Option Nat := none
  for i in 0...row.size do
    if !row[i]! then
      match best with
      | none => best := some i
      | some b => if distance i < distance b then best := some i
  return best

end CrystalNiches
