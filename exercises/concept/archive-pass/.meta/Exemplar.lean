namespace ArchivePass

structure Pass where
  name : String
  age : Nat
  mark : String
  deriving Repr, BEq

def validateAge (input : String) : Except String Nat := do
  match input.toNat? with
  | none => throw "age must be a number"
  | some age =>
    if age < 13 || age > 120 then throw "age must be between 13 and 120"
    return age

def validateName (input : String) : Except String String := do
  let name := input.trimAscii.copy
  if name.isEmpty then throw "name must not be empty"
  if !name.all (fun c => c.isAlpha || c == ' ') then
    throw "name must contain only letters and spaces"
  return name

def validatePass (name age mark : String) : Except String Pass := do
  let name ← validateName name
  let age ← validateAge age
  if !mark.contains '@' then throw "mark must contain @"
  return { name, age, mark }

def validateAll (passes : List (String × String × String)) : Except String (List Pass) :=
  passes.mapM (fun (name, age, mark) => validatePass name age mark)

end ArchivePass
