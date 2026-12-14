namespace CinemaSeats

def seatAt (row : Array Bool) (i : Nat) : String :=
  match row[i]? with
  | some true => "taken"
  | some false => "free"
  | none => "no such seat"

def book (row : Array Bool) (i : Nat) : Array Bool :=
  if i < row.size then row.set! i true else row

def freeSeats (row : Array Bool) : Nat :=
  (row.filter (· == false)).size

def bestFreeSeat (row : Array Bool) : Option Nat := Id.run do
  let middle := row.size / 2
  let distance := fun (i : Nat) => if i < middle then middle - i else i - middle
  let mut best : Option Nat := none
  for i in 0...row.size do
    if !row[i]! then
      match best with
      | none => best := some i
      | some b => if distance i < distance b then best := some i
  return best

end CinemaSeats
