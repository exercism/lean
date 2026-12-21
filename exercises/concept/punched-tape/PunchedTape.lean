namespace PunchedTape

/-- Adds up the rows of a tape on a dial that starts again after `255`. -/
def checksum (tape : ByteArray) : UInt8 :=
  sorry --remove this line and implement the function

/-- Reads the number that takes two rows of a tape, high byte first.
   Arguments:
   1. `tape`: the tape
   2. `position`: the position of the first row of the number
-/
def readNumber (tape : ByteArray) (position : Nat) : Option UInt16 :=
  sorry --remove this line and implement the function

/-- Punches a text as a strip: its number of bytes, its bytes in UTF-8, and their checksum. -/
def punch (text : String) : ByteArray :=
  sorry --remove this line and implement the function

/-- Reads a strip, and returns its text and the position of the row after it.
   Arguments:
   1. `tape`: the tape
   2. `position`: the position of the row where the strip starts
-/
def readStrip (tape : ByteArray) (position : Nat) : Option (String × Nat) :=
  sorry --remove this line and implement the function

/-- Reads the texts of the strips of a tape, up to its end or to the first strip that cannot be read. -/
def readTape (tape : ByteArray) : List String :=
  sorry --remove this line and implement the function

end PunchedTape
