namespace OilCistern

structure Cistern where
  capacity : Nat
  level : IO.Ref Nat

def Cistern.new (capacity : Nat) : IO Cistern := do
  let level ← IO.mkRef capacity
  return { capacity := capacity, level := level }

def Cistern.draw (cistern : Cistern) (measures : Nat) : IO Nat :=
  cistern.level.modifyGet fun level =>
    let drawn := if measures <= level then measures else level
    (drawn, level - drawn)

def Cistern.refill (cistern : Cistern) : IO Nat :=
  cistern.level.modifyGet fun level =>
    (cistern.capacity - level, cistern.capacity)

def fillLamps (cistern : Cistern) (lamps : List Nat) : IO Nat := do
  let mut filled := 0
  for lamp in lamps do
    if lamp <= (← cistern.level.get) then
      let _ ← cistern.draw lamp
      filled := filled + 1
  return filled

def newTally : IO (IO Nat) := do
  let clicks ← IO.mkRef 0
  return clicks.modifyGet fun count => (count + 1, count + 1)

end OilCistern
