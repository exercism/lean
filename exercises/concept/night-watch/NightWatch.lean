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
