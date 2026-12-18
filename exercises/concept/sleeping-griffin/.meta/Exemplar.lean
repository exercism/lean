namespace SleepingGriffin

def mealPrice (ladles : Nat := 2) (bread : Bool := false) : Nat :=
  ladles * 2 + (if bread then 1 else 0)

def tablePrice (meals : Nat) (ladles : Nat := 2) (bread : Bool := false) : Nat :=
  meals * mealPrice ladles bread

def withDiscount (price : Nat) (percent : Nat := 10) : Nat :=
  price - price * percent / 100

def crewSupper (crew : Nat) : Nat :=
  let price := tablePrice crew (bread := true)
  if crew >= 10 then withDiscount price (percent := 15) else price

end SleepingGriffin
