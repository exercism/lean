# Instructions

Below the inner vault, the trail ends at a slab of black stone, deep under the Hollow Observatory.
A bronze plate of Builders' numerals is set into the door, and above it sits the eye of the Arbiter, the machine that accepts no claim without a proof.
Sefa reads the inscription around the eye: say what is true, and show why.
A guess will not open this door.

The Builders wrote a number with three kinds of symbols: a coil for each hundred, a heel for each ten, and a stroke for each one.
These definitions are given in the file `Extra.lean`, which your own file imports.
You can read that file, but you cannot change it.

```lean
def numeral (coils heels strokes : Nat) : Nat := 100 * coils + 10 * heels + strokes

def plate : List Nat := [numeral 1 4 4, numeral 0 8 1, numeral 2 2 5, numeral 0 3 6]
```

`numeral` returns the value of a numeral, and `plate` holds the four numbers on the door.

The exercise file states every claim you make to the Arbiter as a theorem, and you replace its `sorry` with a proof.
Like the Arbiter, Lean only accepts the file when every proof is correct.

## 1. Read the first numeral

The first numeral on the plate has one coil, four heels and four strokes.

Prove `first_numeral : numeral 1 4 4 = 144`.

## 2. Read two more

The Arbiter wants the second and the third numeral in a single claim.

Prove `two_numerals : numeral 0 8 1 = 81 ∧ numeral 2 2 5 = 225`.

## 3. Settle a doubtful reading

The last numeral is worn, and Sefa cannot tell its heels from its strokes: it reads sixty-three or thirty-six.
The Arbiter accepts a claim that leaves both readings open.

Prove `doubtful_numeral : numeral 0 3 6 = 63 ∨ numeral 0 3 6 = 36`.

## 4. Find the pattern

Tobin notices that nine divides every number on the plate.

Prove `plate_nines : ∀ n ∈ plate, n % 9 = 0`.

## 5. Check any plate

The eye blinks, and the numerals change: the door has many plates, and the Arbiter asks the same question about each of them.

Define `allNines`, a function that takes the list of numbers on a plate.
It returns whether nine divides every one of them.
Write it by deciding a proposition, not with a function on lists.

```lean
#eval allNines [18, 27, 90] -- true
#eval allNines [18, 28]     -- false
```

## 6. Follow two trails

The plate goes dark, and the eye turns to you.
Before the door opens, the Arbiter wants to know who has already passed through it.

Nothing can compute the answer: all you have is what the expedition has found out so far.
`Extra.lean` records it as axioms, facts that Lean accepts without a proof:

```lean
inductive Traveler where
  | ilva
  | varro
  | brann

axiom HasLens : Traveler → Prop
axiom ReadPlate : Traveler → Prop
axiom Entered : Traveler → Prop

axiom emptyCase : HasLens .ilva
axiom rubbing : ReadPlate .varro
axiom lensReads : ∀ t, HasLens t → ReadPlate t
axiom plateOpens : ∀ t, ReadPlate t → Entered t
```

`HasLens t` says that traveler `t` carries a Builders' lens, `ReadPlate t` that `t` has read the plate, and `Entered t` that `t` has gone through the door.

| fact         | how the expedition knows it                                                  |
| ------------ | ---------------------------------------------------------------------------- |
| `emptyCase`  | Ilva's lens case, back in the workshop, was empty.                           |
| `rubbing`    | A rubbing of this plate, with its numerals worked out, lay in Varro's camp.  |
| `lensReads`  | Whoever carries a Builders' lens can read the plate.                         |
| `plateOpens` | The inscription says that the door opens to anyone who has read its plate.   |

Prove `varro_entered : Entered .varro`.

Prove `ilva_entered : Entered .ilva`.

## 7. Answer the Arbiter

The Arbiter asks its question: who carried a lens through this door?

Define the constant `lensBearer`, the traveler who did.

Prove `lensBearer_entered : HasLens lensBearer ∧ Entered lensBearer`.
The facts prove this claim for one traveler only.
