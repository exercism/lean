namespace VaultDoor

/- Throws an error if the typed code is wrong.
   Arguments:
   1. `secret`: the secret code
   2. `code`: the code that was typed
-/
def checkCode (secret code : String) : IO Unit :=
  sorry -- replace `sorry` with your implementation

/- Returns the message that the vault shows.
   Arguments:
   1. `secret`: the secret code
   2. `code`: the code that was typed
-/
def openVault (secret code : String) : IO String :=
  sorry -- replace `sorry` with your implementation

/- Tries the codes in order, and returns whether one was right.
   Arguments:
   1. `secret`: the secret code
   2. `codes`: the codes to try
-/
def attempt (secret : String) (codes : List String) : IO Bool :=
  sorry -- replace `sorry` with your implementation

/- Returns the code in `input`, or an error if it is not four digits. -/
def validateCode (input : String) : Except String String :=
  sorry -- replace `sorry` with your implementation

/- Reads a code from the keypad, and tries to open the vault with `secret`. -/
def enterCode (secret : String) : IO String :=
  sorry -- replace `sorry` with your implementation

end VaultDoor
