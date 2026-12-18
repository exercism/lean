# Instructions

The crew camps at the foot of the hoist, and in the morning its rope lies in coils on the floor: someone has cut it in the night, and until it is spliced, nobody goes back up.
Tobin calls an inquest, and puts you in the chair, because you are the only one who was not on his watch list.
This close to the Arbiter, a suspicion is worth nothing: every step of the inquest has to be proved.

What is known about the night is recorded in the file `Extra.lean`, which your own file imports.
You can read that file, but you cannot change it.
It states each fact as an axiom, which Lean accepts without a proof:

```lean
inductive Crew where
  | tobin
  | sefa
  | brann

axiom OnWatch : Crew → Prop
axiom AtRope : Crew → Prop
axiom HadChance : Crew → Prop
axiom HadCutters : Crew → Prop
axiom Asleep : Crew → Prop
axiom Lit : Nat → Prop
axiom CutRope : Crew → Prop

axiom watchList : OnWatch .brann
axiom post : ∀ c, OnWatch c → AtRope c
axiom ropeTimes : ∀ c, AtRope c → HadChance c
axiom pack : HadCutters .brann
axiom snoring : Asleep .tobin
axiom scrolls : Asleep .sefa
axiom firstLantern : Lit 0
axiom chain : ∀ n, Lit n → Lit (n + 1)
axiom verdict : (∀ n, Lit n) → ∀ c, HadChance c ∧ HadCutters c → CutRope c
```

`OnWatch c` says that `c` stood the second watch, `AtRope c` that `c` was alone at the foot of the hoist during that watch, and `HadChance c` that `c` had the chance to cut the rope.
`HadCutters c` says that `c` had a tool that cuts wire rope, `Asleep c` that `c` slept through the second watch, and `CutRope c` that `c` cut the rope.
`Lit n` says that lantern `n` of the corridor, the only way into the camp, burned all night.

| fact           | how the inquest knows it                                                                                  |
| -------------- | --------------------------------------------------------------------------------------------------------- |
| `watchList`    | Tobin's watch list has Brann on the second watch.                                                         |
| `post`         | The post of the second watch is the foot of the hoist.                                                    |
| `ropeTimes`    | The rope was whole when the first watch ended, and cut when the third began.                              |
| `pack`         | A clockmaker's wire cutters lay in Brann's pack.                                                          |
| `snoring`      | You heard Tobin snore through the second watch.                                                           |
| `scrolls`      | Sefa fell asleep over her scrolls beside your lamp, and did not stir.                                     |
| `firstLantern` | The first lantern of the corridor burned all night.                                                       |
| `chain`        | A Builders' lantern that burns keeps the next one burning.                                                |
| `verdict`      | With every lantern lit, no stranger came in unseen, and whoever had both chance and cutters cut the rope. |

The exercise file states each theorem, and you replace its `sorry` with a tactic proof.

## 1. Find who had the chance

Prove `watch_chance (c : Crew) : OnWatch c → HadChance c`.

## 2. Name a suspect

Prove `brann_suspect : HadChance .brann ∧ HadCutters .brann`.

## 3. Hear the alibis

Tobin wants it on record where everyone was.

Prove `alibi_or_watch (c : Crew) : Asleep c ∨ OnWatch c`.

## 4. Read the candle

Brann says that he was relieved after a few minutes, too soon to cut a rope of wire.
The candle of the second watch says otherwise: a watch candle burns down one mark when it is lit, and two marks for every hour, and this one burned down seven marks.
`Extra.lean` has the function for it:

```lean
def burned (hours : Nat) : Nat := 2 * hours + 1
```

Prove `candle (hours : Nat) : burned hours = 7 → hours = 3`.

## 5. Rule out a stranger

Sefa asks whether one of Varro's crew could have crept in through the corridor.
Nobody counted its lanterns, so the claim has to hold for every one of them.

Prove `corridor_lit (n : Nat) : Lit n`.

## 6. Close the inquest

Define the constant `saboteur`, the member of the crew who cut the rope.

Prove `saboteur_cut : CutRope saboteur`.
The facts prove this claim for one member of the crew only.
