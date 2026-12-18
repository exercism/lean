import Extra

namespace ArbitersDoor

theorem first_numeral : numeral 1 4 4 = 144 :=
  rfl

theorem two_numerals : numeral 0 8 1 = 81 ∧ numeral 2 2 5 = 225 :=
  ⟨rfl, rfl⟩

theorem doubtful_numeral : numeral 0 3 6 = 63 ∨ numeral 0 3 6 = 36 :=
  Or.inr rfl

theorem plate_nines : ∀ n ∈ plate, n % 9 = 0 :=
  by decide

/-- Returns whether nine divides every number in `numbers`. -/
def allNines (numbers : List Nat) : Bool :=
  decide (∀ n ∈ numbers, n % 9 = 0)

theorem varro_entered : Entered .varro :=
  plateOpens .varro rubbing

theorem ilva_entered : Entered .ilva :=
  plateOpens .ilva (lensReads .ilva emptyCase)

/-- The traveler who carried a lens through the door.
    `noncomputable` keeps this constant out of the compiled program: claims name it, and nothing runs it. -/
noncomputable def lensBearer : Traveler :=
  .ilva

theorem lensBearer_entered : HasLens lensBearer ∧ Entered lensBearer :=
  ⟨emptyCase, ilva_entered⟩

end ArbitersDoor
