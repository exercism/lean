namespace GuardiansScale

abbrev Load := { n : Nat // n ≤ 130 }

/-- The toll for every load, from `0` to `130` stone. -/
def tolls : Vector Nat 131 :=
  Vector.ofFn fun i =>
    if i.val < 18 then 0 else if i.val ≤ 25 then 10 else if i.val < 65 then 20 else 5

/-- Returns `n` as a load, if the bridge can bear it. -/
def mkLoad (n : Nat) : Option Load :=
  sorry --remove this line and implement the function

/-- Returns whether `load` is a heavy load. -/
def isHeavy (load : Load) : Bool :=
  sorry --remove this line and implement the function

/-- Returns `load` with one more stone, if the bridge can still bear it. -/
def addStone (load : Load) : Option Load :=
  sorry --remove this line and implement the function

/-- Returns the names of the travelers in `travelers` whose weight is a heavy load. -/
def sendAlone (travelers : List (String × Nat)) : List String :=
  sorry --remove this line and implement the function

/-- Returns the toll for `load`. -/
def toll (load : Load) : Nat :=
  sorry --remove this line and implement the function

end GuardiansScale
