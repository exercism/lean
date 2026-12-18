namespace VaultDoor

def checkCode (secret code : String) : IO Unit := do
  if code != secret then throw (IO.userError "wrong code")

def openVault (secret code : String) : IO String := do
  try
    checkCode secret code
    return "vault open"
  catch e =>
    return s!"access denied: {e}"

def attempt (secret : String) (codes : List String) : IO Bool := do
  try
    let mut failures := 0
    for code in codes do
      IO.println s!"Trying {code}"
      try
        checkCode secret code
        return true
      catch _ =>
        failures := failures + 1
        if failures == 3 then throw (IO.userError "vault locked")
    return false
  finally
    IO.println "Door closed"

def validateCode (input : String) : Except String String :=
  let code := input.trimAscii.copy
  if code.length == 4 && code.all Char.isDigit then .ok code
  else .error "a code has four digits"

def enterCode (secret : String) : IO String := do
  let line ← (← IO.getStdin).getLine
  let code ← IO.ofExcept (validateCode line)
  openVault secret code

end VaultDoor
