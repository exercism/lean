namespace ExpeditionRoster

structure Member where
  name : String
  rank : Nat := 1
  stamina : Nat := 100
  coins : Nat := 0
  deriving Repr, BEq

def enlist (name : String) : Member :=
  { name := name }

def tire (member : Member) (amount : Nat) : Member :=
  { member with stamina := member.stamina - amount }

def promote (member : Member) : Member :=
  let rank := member.rank + 1
  { member with rank := rank, stamina := 90 + 10 * rank }

def buyTonic (member : Member) : Member :=
  let maxHealth := 90 + 10 * member.rank
  let healed := member.stamina + 25
  if member.coins < 10 then member
  else
    { member with
      stamina := if healed > maxHealth then maxHealth else healed,
      coins := member.coins - 10 }

end ExpeditionRoster
