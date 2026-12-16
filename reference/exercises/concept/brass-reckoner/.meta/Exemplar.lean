namespace BrassReckoner

def increment (r : UInt8) : UInt8 :=
  r + 1

def addWithCarry (a b : UInt8) : UInt8 × Bool :=
  (a + b, a + b < a)

def toSigned (r : UInt8) : Int :=
  r.toInt8.toInt

def drawer (high low : UInt8) : UInt16 :=
  high.toUInt16 * 256 + low.toUInt16

def countdown (reading : UInt8) (ticks : Nat) : UInt8 :=
  reading - ticks.toUInt8

end BrassReckoner
