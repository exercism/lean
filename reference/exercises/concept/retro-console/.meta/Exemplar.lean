namespace RetroConsole

def increment (r : UInt8) : UInt8 :=
  r + 1

def addWithCarry (a b : UInt8) : UInt8 × Bool :=
  let sum := a + b
  (sum, sum < a)

def toSigned (r : UInt8) : Int :=
  r.toInt8.toInt

def address (high low : UInt8) : UInt16 :=
  high.toUInt16 * 256 + low.toUInt16

def tick (timer : UInt8) (frames : Nat) : UInt8 :=
  timer - frames.toUInt8

end RetroConsole
