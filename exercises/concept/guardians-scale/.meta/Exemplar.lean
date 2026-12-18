namespace GuardiansScale

abbrev Load := { n : Nat // n ≤ 130 }

/-- The toll for every load, from `0` to `130` stone. -/
def tolls : Vector Nat 131 :=
  Vector.ofFn fun i =>
    if i.val < 18 then 0 else if i.val ≤ 25 then 10 else if i.val < 65 then 20 else 5

def mkLoad (n : Nat) : Option Load :=
  if h : n ≤ 130 then some ⟨n, h⟩ else none

def isHeavy (load : Load) : Bool :=
  load.val ≥ 18

def addStone (load : Load) : Option Load :=
  mkLoad (load.val + 1)

def sendAlone (travelers : List (String × Nat)) : List String :=
  travelers.filterMap (fun (name, weighed) =>
    match mkLoad weighed with
    | some load => if isHeavy load then some name else none
    | none => none)

def toll (load : Load) : Nat :=
  tolls[load.val]

end GuardiansScale
