namespace BrassPeddler

def wareName (code : Nat) : String :=
  match code with
  | 1 => "rope"
  | 2 => "candles"
  | 3 => "chalk"
  | _ => "unknown"

def shelfOf (lever : Char) : Nat :=
  match lever with
  | 'A' | 'a' => 1
  | 'B' | 'b' => 2
  | 'C' | 'c' => 3
  | _ => 0

def price (shelf : Nat) (hasToken : Bool) : Nat :=
  match shelf, hasToken with
  | 1, _ => 2
  | 2, false => 3
  | 2, true => 2
  | 3, false => 4
  | 3, true => 3
  | _, _ => 0

def changeMessage : Nat → String
  | 0 => "No change"
  | 1 => "1 coin returned"
  | n + 2 => s!"{n + 2} coins returned"

end BrassPeddler
