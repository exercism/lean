namespace LogParser

def level (line : String) : String :=
  match line.splitOn ":" with
  | first :: _ => first.trimAscii.copy.toUpper
  | [] => ""

def message (line : String) : String :=
  match line.splitOn ":" with
  | _ :: rest => (":".intercalate rest).trimAscii.copy
  | [] => ""

def errorCode (line : String) : Option Nat :=
  ((message line).splitOn " ").getLast?.bind String.toNat?

def reformat (line : String) : String :=
  s!"{message line} ({(level line).toLower})"

def hideNumbers (line : String) : String :=
  line.map (fun c => if c.isDigit then '#' else c)

end LogParser
