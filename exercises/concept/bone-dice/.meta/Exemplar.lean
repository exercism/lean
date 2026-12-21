namespace BoneDice

def rollTotal (gen : StdGen) : Nat × StdGen :=
  let (first, gen) := randNat gen 1 8
  let (second, gen) := randNat gen 1 8
  (first + second, gen)

def rollMany (count : Nat) (gen : StdGen) : List Nat × StdGen :=
  match count with
  | 0 => ([], gen)
  | rest + 1 =>
    let (roll, gen) := randNat gen 1 8
    let (rolls, gen) := rollMany rest gen
    (roll :: rolls, gen)

def drawLot (cup : List String) (gen : StdGen) : Option (String × List String) × StdGen :=
  if cup.isEmpty then
    (none, gen)
  else
    let (position, gen) := randNat gen 0 (cup.length - 1)
    match cup[position]? with
    | some name => (some (name, cup.take position ++ cup.drop (position + 1)), gen)
    | none => (none, gen)

def drawingOrder (cup : List String) (gen : StdGen) : List String × StdGen := Id.run do
  let mut cup := cup
  let mut gen := gen
  let mut order := []
  for _ in 0...cup.length do
    match drawLot cup gen with
    | (some (name, rest), next) =>
      order := order ++ [name]
      cup := rest
      gen := next
    | (none, next) =>
      gen := next
  return (order, gen)

def replay (seed count : Nat) : IO (List Nat) := do
  IO.setRandSeed seed
  let mut rolls := []
  for _ in 0...count do
    rolls := rolls ++ [← IO.rand 1 8]
  return rolls

end BoneDice
