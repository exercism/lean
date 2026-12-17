namespace ArbitersDoor

def numeral (coils heels strokes : Nat) : Nat := 100 * coils + 10 * heels + strokes

def plate : List Nat := [numeral 1 4 4, numeral 0 8 1, numeral 2 2 5, numeral 0 3 6]

theorem first_numeral : numeral 1 4 4 = 144 :=
  sorry --remove this line and implement the proof

theorem two_numerals : numeral 0 8 1 = 81 ∧ numeral 2 2 5 = 225 :=
  sorry --remove this line and implement the proof

theorem doubtful_numeral : numeral 0 3 6 = 63 ∨ numeral 0 3 6 = 36 :=
  sorry --remove this line and implement the proof

theorem plate_nines : ∀ n ∈ plate, n % 9 = 0 :=
  sorry --remove this line and implement the proof

/-- Returns whether nine divides every number in `numbers`. -/
def allNines (numbers : List Nat) : Bool :=
  sorry --remove this line and implement the function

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

theorem varro_entered : Entered .varro :=
  sorry --remove this line and implement the proof

theorem ilva_entered : Entered .ilva :=
  sorry --remove this line and implement the proof

/-- The traveler who carried a lens through the door.
    `noncomputable` keeps this constant out of the compiled program: claims name it, and nothing runs it. -/
noncomputable def lensBearer : Traveler :=
  sorry --remove this line and define the constant

theorem lensBearer_entered : HasLens lensBearer ∧ Entered lensBearer :=
  sorry --remove this line and implement the proof

end ArbitersDoor
