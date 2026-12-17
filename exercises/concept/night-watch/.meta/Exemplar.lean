namespace NightWatch

inductive Crew where
  | tobin
  | sefa
  | brann
  deriving Repr, BEq

/-- `OnWatch c` says that `c` stood the second watch. -/
axiom OnWatch : Crew → Prop

/-- `AtRope c` says that `c` was alone at the foot of the hoist during the second watch. -/
axiom AtRope : Crew → Prop

/-- `HadChance c` says that `c` had the chance to cut the rope. -/
axiom HadChance : Crew → Prop

/-- `HadCutters c` says that `c` had a tool that cuts wire rope. -/
axiom HadCutters : Crew → Prop

/-- `Asleep c` says that `c` slept through the second watch. -/
axiom Asleep : Crew → Prop

/-- `Lit n` says that lantern `n` of the corridor burned all night. -/
axiom Lit : Nat → Prop

/-- `CutRope c` says that `c` cut the rope. -/
axiom CutRope : Crew → Prop

/-- Tobin's watch list has Brann on the second watch. -/
axiom watchList : OnWatch .brann

/-- The post of the second watch is the foot of the hoist. -/
axiom post : ∀ c, OnWatch c → AtRope c

/-- The rope was whole when the first watch ended, and cut when the third began. -/
axiom ropeTimes : ∀ c, AtRope c → HadChance c

/-- A clockmaker's wire cutters lay in Brann's pack. -/
axiom pack : HadCutters .brann

/-- You heard Tobin snore through the second watch. -/
axiom snoring : Asleep .tobin

/-- Sefa fell asleep over her scrolls beside your lamp, and did not stir. -/
axiom scrolls : Asleep .sefa

/-- The first lantern of the corridor burned all night. -/
axiom firstLantern : Lit 0

/-- A Builders' lantern that burns keeps the next one burning. -/
axiom chain : ∀ n, Lit n → Lit (n + 1)

/-- With every lantern of the corridor lit, no stranger came in unseen,
    and whoever had both the chance and the cutters cut the rope. -/
axiom verdict : (∀ n, Lit n) → ∀ c, HadChance c ∧ HadCutters c → CutRope c

/-- The number of marks that a watch candle burns down in `hours` hours. -/
def burned (hours : Nat) : Nat := 2 * hours + 1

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
