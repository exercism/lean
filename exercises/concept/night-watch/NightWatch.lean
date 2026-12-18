import Extra

namespace NightWatch

theorem watch_chance (c : Crew) : OnWatch c → HadChance c := by
  sorry --remove this line and implement the proof

theorem brann_suspect : HadChance .brann ∧ HadCutters .brann := by
  sorry --remove this line and implement the proof

theorem alibi_or_watch (c : Crew) : Asleep c ∨ OnWatch c := by
  sorry --remove this line and implement the proof

theorem candle (hours : Nat) : burned hours = 7 → hours = 3 := by
  sorry --remove this line and implement the proof

theorem corridor_lit (n : Nat) : Lit n := by
  sorry --remove this line and implement the proof

/-- The member of the crew who cut the rope.
    `noncomputable` keeps this constant out of the compiled program: claims name it, and nothing runs it. -/
noncomputable def saboteur : Crew :=
  sorry --remove this line and define the constant

theorem saboteur_cut : CutRope saboteur := by
  sorry --remove this line and implement the proof

end NightWatch
