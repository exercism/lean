namespace PotionBrewer

/-- Returns the potency after adding an ingredient twice.
   Arguments:
   1. `effect`: the effect of the ingredient
   2. `potency`: the potency before adding the ingredient
-/
def applyTwice (effect : Nat → Nat) (potency : Nat) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the effect of a booster that adds `amount` to the potency. -/
def boost (amount : Nat) : Nat → Nat :=
  sorry --remove this line and implement the function

/-- Returns the potency after adding two ingredients, one after the other.
   Arguments:
   1. `first`: the effect of the first ingredient
   2. `second`: the effect of the second ingredient
   3. `potency`: the potency before adding the ingredients
-/
def brew (first second : Nat → Nat) (potency : Nat) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the potency after adding an ingredient, but never more than the limit.
   Arguments:
   1. `limit`: the highest allowed potency
   2. `effect`: the effect of the ingredient
   3. `potency`: the potency before adding the ingredient
-/
def stabilize (limit : Nat) (effect : Nat → Nat) (potency : Nat) : Nat :=
  sorry --remove this line and implement the function

end PotionBrewer
