namespace CharacterSheet

-- Define the `Character` structure here, with the fields `name`, `level`, `health` and `gold`.

/- Returns a new character called `name`. -/
def newCharacter (name : String) : Character :=
  sorry -- replace `sorry` with your implementation

/- Returns the character after a hit.
   Arguments:
   1. `character`: the character that was hit
   2. `amount`: the damage of the hit
-/
def takeDamage (character : Character) (amount : Nat) : Character :=
  sorry -- replace `sorry` with your implementation

/- Returns `character` after levelling up. -/
def levelUp (character : Character) : Character :=
  sorry -- replace `sorry` with your implementation

/- Returns `character` after trying to buy a potion. -/
def buyPotion (character : Character) : Character :=
  sorry -- replace `sorry` with your implementation

end CharacterSheet
