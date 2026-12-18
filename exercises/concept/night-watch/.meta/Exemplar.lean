import Extra

namespace NightWatch

theorem watch_chance (c : Crew) : OnWatch c → HadChance c := by
  intro h
  exact ropeTimes c (post c h)

theorem brann_suspect : HadChance .brann ∧ HadCutters .brann := by
  constructor
  · exact watch_chance .brann watchList
  · exact pack

theorem alibi_or_watch (c : Crew) : Asleep c ∨ OnWatch c := by
  cases c
  · exact Or.inl snoring
  · exact Or.inl scrolls
  · exact Or.inr watchList

theorem candle (hours : Nat) : burned hours = 7 → hours = 3 := by
  intro h
  unfold burned at h
  omega

theorem corridor_lit (n : Nat) : Lit n := by
  induction n with
  | zero => exact firstLantern
  | succ k ih => exact chain k ih

noncomputable def saboteur : Crew := .brann

theorem saboteur_cut : CutRope saboteur := by
  exact verdict corridor_lit .brann brann_suspect

end NightWatch
