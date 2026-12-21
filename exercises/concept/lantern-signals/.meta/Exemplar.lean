namespace LanternSignals

def light (ring : BitVec 7) (lantern : Fin 7) : BitVec 7 :=
  ring ||| (1#7 <<< lantern.val)

def countLit {w : Nat} (ring : BitVec w) : Nat :=
  ((List.range w).filter ring.getLsbD).length

def turnsUntil (ring target : BitVec 7) : Option Nat :=
  (List.range 7).find? fun steps => ring.rotateLeft steps == target

def dayAndNight (ring : BitVec 7) : BitVec 3 × BitVec 4 :=
  (ring.extractLsb' 0 3, ring.extractLsb' 3 4)

def nextHour (ring : BitVec 7) : BitVec 7 :=
  ring.rotateLeft 1 ^^^ ring.rotateRight 1

end LanternSignals
