namespace RobotFactory

inductive Part where
  | head
  | arm
  | wheel
  deriving Repr

structure Stock where
  heads : Nat
  arms : Nat
  wheels : Nat
  deriving Repr, BEq

inductive Model where
  | scout
  | lifter
  deriving Repr

abbrev Factory := ExceptT String (StateM Stock)

def takePart (part : Part) : Factory Unit := do
  let stock ← get
  match part with
  | .head =>
    if stock.heads == 0 then throw "out of heads"
    set { stock with heads := stock.heads - 1 }
  | .arm =>
    if stock.arms == 0 then throw "out of arms"
    set { stock with arms := stock.arms - 1 }
  | .wheel =>
    if stock.wheels == 0 then throw "out of wheels"
    set { stock with wheels := stock.wheels - 1 }

def buildRobot (model : Model) : Factory String := do
  let (parts, name) := match model with
    | .scout => ([Part.head, .wheel, .wheel, .wheel], "scout")
    | .lifter => ([Part.head, .arm, .arm, .wheel, .wheel], "lifter")
  for part in parts do
    takePart part
  return s!"{name} built"

def buildAll (models : List Model) (stock : Stock) : Except String Nat × Stock :=
  let build : Factory Nat := do
    let robots ← models.mapM buildRobot
    return robots.length
  Id.run (build.run.run stock)

end RobotFactory
