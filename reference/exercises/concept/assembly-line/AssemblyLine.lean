namespace AssemblyLine

/-- The four stations of the assembly line. -/
def cut (part : Nat) : Nat := part * 2
def polish (part : Nat) : Nat := part + 3
def paint (part : Nat) : Nat := part * 10
def pack (part : Nat) : Nat := part + 1

/-- Polishes a part, then paints it. -/
def polishAndPaint : Nat → Nat :=
  sorry --remove this line and implement the function

/-- Returns the score of `part` after all four stations. -/
def fullLine (part : Nat) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the whole line, with the station `extra` between painting and packing. -/
def customLine (extra : Nat → Nat) : Nat → Nat :=
  sorry --remove this line and implement the function

/-- Returns whether `part`, after the full line, has a score divisible by 3. -/
def passesInspection (part : Nat) : Bool :=
  sorry --remove this line and implement the function

end AssemblyLine
