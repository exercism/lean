namespace CaptainsLog

def kind (entry : String) : String :=
  match entry.splitOn ":" with
  | first :: _ => first.trimAscii.copy.toUpper
  | [] => ""

def note (entry : String) : String :=
  match entry.splitOn ":" with
  | _ :: rest => (":".intercalate rest).trimAscii.copy
  | [] => ""

def amount (entry : String) : Option Nat :=
  ((note entry).splitOn " ").getLast?.bind String.toNat?

def reformat (entry : String) : String :=
  s!"{note entry} ({(kind entry).toLower})"

def hideNumbers (entry : String) : String :=
  entry.map (fun c => if c.isDigit then '#' else c)

end CaptainsLog
