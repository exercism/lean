namespace PotionBrewer

def applyTwice (effect : Nat → Nat) (potency : Nat) : Nat :=
  effect (effect potency)

def boost (amount : Nat) : Nat → Nat :=
  fun potency => potency + amount

def brew (first second : Nat → Nat) (potency : Nat) : Nat :=
  second (first potency)

def stabilize (limit : Nat) (effect : Nat → Nat) (potency : Nat) : Nat :=
  let result := effect potency
  if result > limit then limit else result

end PotionBrewer
