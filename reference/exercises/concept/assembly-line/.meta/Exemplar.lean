namespace AssemblyLine

def cut (part : Nat) : Nat := part * 2
def polish (part : Nat) : Nat := part + 3
def paint (part : Nat) : Nat := part * 10
def pack (part : Nat) : Nat := part + 1

def polishAndPaint : Nat → Nat :=
  paint ∘ polish

def fullLine (part : Nat) : Nat :=
  part |> cut |> polish |> paint |> pack

def customLine (extra : Nat → Nat) : Nat → Nat :=
  pack ∘ extra ∘ paint ∘ polish ∘ cut

def passesInspection (part : Nat) : Bool :=
  (· % 3 == 0) <| fullLine part

end AssemblyLine
