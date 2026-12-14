namespace AssemblyLine

/- The four stations of the assembly line. -/
def cut (part : Nat) : Nat := part * 2
def polish (part : Nat) : Nat := part + 3
def paint (part : Nat) : Nat := part * 10
def pack (part : Nat) : Nat := part + 1

/- Polishes a part, then paints it. -/
def polishAndPaint : Nat → Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns the serial number of `part` after all four stations. -/
def fullLine (part : Nat) : Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns the whole line, with the station `extra` between painting and packing. -/
def customLine (extra : Nat → Nat) : Nat → Nat :=
  sorry -- replace `sorry` with your implementation

/- Returns whether `part`, after the full line, has a serial number divisible by 3. -/
def passesInspection (part : Nat) : Bool :=
  sorry -- replace `sorry` with your implementation

end AssemblyLine
