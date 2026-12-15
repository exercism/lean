namespace RetroConsole

/-- Returns `r` plus one, as the console computes it. -/
def increment (r : UInt8) : UInt8 :=
  sorry --remove this line and implement the function

/-- Returns the sum of two registers, and whether it overflowed.
   Arguments:
   1. `a`: the first register
   2. `b`: the second register
-/
def addWithCarry (a b : UInt8) : UInt8 × Bool :=
  sorry --remove this line and implement the function

/-- Returns `r` read as a signed number. -/
def toSigned (r : UInt8) : Int :=
  sorry --remove this line and implement the function

/-- Returns the address stored in two registers.
   Arguments:
   1. `high`: the high byte
   2. `low`: the low byte
-/
def address (high low : UInt8) : UInt16 :=
  sorry --remove this line and implement the function

/-- Returns the timer register after some frames.
   Arguments:
   1. `timer`: the value of the timer register
   2. `frames`: the number of frames that passed
-/
def tick (timer : UInt8) (frames : Nat) : UInt8 :=
  sorry --remove this line and implement the function

end RetroConsole
