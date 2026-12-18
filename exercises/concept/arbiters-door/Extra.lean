namespace ArbitersDoor

def numeral (coils heels strokes : Nat) : Nat := 100 * coils + 10 * heels + strokes

def plate : List Nat := [numeral 1 4 4, numeral 0 8 1, numeral 2 2 5, numeral 0 3 6]

inductive Traveler where
  | ilva
  | varro
  | brann
  deriving Repr, BEq

/-- `HasLens t` says that traveler `t` carries a Builders' lens. -/
axiom HasLens : Traveler → Prop

/-- `ReadPlate t` says that traveler `t` has read the plate on the door. -/
axiom ReadPlate : Traveler → Prop

/-- `Entered t` says that traveler `t` has gone through the door. -/
axiom Entered : Traveler → Prop

/-- Ilva's lens case, back in the workshop, was empty. -/
axiom emptyCase : HasLens .ilva

/-- A rubbing of the plate, with its numerals worked out, lay in Varro's camp. -/
axiom rubbing : ReadPlate .varro

/-- Whoever carries a Builders' lens can read the plate. -/
axiom lensReads : ∀ t, HasLens t → ReadPlate t

/-- The door opens to anyone who has read its plate. -/
axiom plateOpens : ∀ t, ReadPlate t → Entered t

end ArbitersDoor
