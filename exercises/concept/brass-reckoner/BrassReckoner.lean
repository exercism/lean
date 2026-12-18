namespace BrassReckoner

/-- Returns `r` plus one, as a dial of the reckoner shows it. -/
def increment (r : UInt8) : UInt8 :=
  sorry --remove this line and implement the function

/-- Returns the sum of two dials, and whether it went past the end of the dial.
   Arguments:
   1. `a`: the first dial
   2. `b`: the second dial
-/
def addWithCarry (a b : UInt8) : UInt8 × Bool :=
  sorry --remove this line and implement the function

/-- Returns `r` read as a signed number. -/
def toSigned (r : UInt8) : Int :=
  sorry --remove this line and implement the function

/-- Returns the number of the drawer that two dials point to.
   Arguments:
   1. `high`: the high dial
   2. `low`: the low dial
-/
def drawer (high low : UInt8) : UInt16 :=
  sorry --remove this line and implement the function

/-- Returns what the countdown dial shows after some ticks.
   Arguments:
   1. `reading`: what the countdown dial shows now
   2. `ticks`: the number of ticks that passed
-/
def countdown (reading : UInt8) (ticks : Nat) : UInt8 :=
  sorry --remove this line and implement the function

end BrassReckoner
