namespace LogParser

/-- Returns the level of `line`, in upper case. -/
def level (line : String) : String :=
  sorry --remove this line and implement the function

/-- Returns the message of `line`. -/
def message (line : String) : String :=
  sorry --remove this line and implement the function

/-- Returns the error code at the end of the message of `line`, if there is one. -/
def errorCode (line : String) : Option Nat :=
  sorry --remove this line and implement the function

/-- Returns `line` in the new log format. -/
def reformat (line : String) : String :=
  sorry --remove this line and implement the function

/-- Returns `line` with every digit replaced by `#`. -/
def hideNumbers (line : String) : String :=
  sorry --remove this line and implement the function

end LogParser
