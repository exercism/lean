namespace CharacterSheet

structure Character where
  name : String
  level : Nat := 1
  health : Nat := 100
  gold : Nat := 0
  deriving Repr, BEq

def newCharacter (name : String) : Character :=
  { name := name }

def takeDamage (character : Character) (amount : Nat) : Character :=
  { character with health := character.health - amount }

def levelUp (character : Character) : Character :=
  let level := character.level + 1
  { character with level := level, health := 90 + 10 * level }

def buyPotion (character : Character) : Character :=
  let maxHealth := 90 + 10 * character.level
  let healed := character.health + 25
  if character.gold < 10 then character
  else
    { character with
      health := if healed > maxHealth then maxHealth else healed,
      gold := character.gold - 10 }

end CharacterSheet
