namespace RelicKeeper

class Relic (α : Type) where
  label : α → String
  draw : α → Nat

structure Lantern where
  maker : String
  facets : Nat
  lit : Bool
  deriving Repr

structure Chime where
  room : String
  volume : Nat
  deriving Repr

instance : Relic Lantern where
  label lantern := lantern.maker ++ " lantern"
  draw lantern := if lantern.lit then 2 * lantern.facets else 1

instance : Relic Chime where
  label chime := chime.room ++ " chime"
  draw chime := 5 + chime.volume / 10

def totalDraw [Relic α] (relics : List α) : Nat :=
  relics.foldl (fun total relic => total + Relic.draw relic) 0

def statusLine [Relic α] (relic : α) : String :=
  s!"{Relic.label relic}: {Relic.draw relic} sparks"

def mostDraw [Relic α] (relics : List α) : Option String :=
  match relics with
  | [] => none
  | first :: rest =>
    let best := rest.foldl
      (fun best relic => if Relic.draw relic > Relic.draw best then relic else best)
      first
    some (Relic.label best)

end RelicKeeper
