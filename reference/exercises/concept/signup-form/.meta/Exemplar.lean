namespace SignupForm

structure Form where
  name : String
  age : Nat
  email : String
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

def validateForm (name age email : String) : Except String Form := do
  let name ← validateName name
  let age ← validateAge age
  if !email.contains '@' then throw "email must contain @"
  return { name, age, email }

def validateAll (forms : List (String × String × String)) : Except String (List Form) :=
  forms.mapM (fun (name, age, email) => validateForm name age email)

end SignupForm
