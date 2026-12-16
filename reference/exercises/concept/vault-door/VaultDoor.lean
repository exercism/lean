namespace VaultDoor

/-- Throws an error if the entered code is wrong.
   Arguments:
   1. `secret`: the secret code
   2. `code`: the code that was entered
-/
def checkCode (secret code : String) : IO Unit :=
  sorry --remove this line and implement the function

/-- Returns the message that the vault shows.
   Arguments:
   1. `secret`: the secret code
   2. `code`: the code that was entered
-/
def openVault (secret code : String) : IO String :=
  sorry --remove this line and implement the function

/-- Tries the codes in order, and returns whether one was right.
   Arguments:
   1. `secret`: the secret code
   2. `codes`: the codes to try
-/
def attempt (secret : String) (codes : List String) : IO Bool :=
  sorry --remove this line and implement the function

/-- Returns the code in `input`, or an error if it is not four digits. -/
def validateCode (input : String) : Except String String :=
  sorry --remove this line and implement the function

/-- Reads a code from the studs, and tries to open the vault with `secret`. -/
def enterCode (secret : String) : IO String :=
  sorry --remove this line and implement the function

end VaultDoor
