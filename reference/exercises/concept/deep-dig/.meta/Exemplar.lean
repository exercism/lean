namespace DeepDig

def firstWeekDug (log : List Nat) : Nat := Id.run do
  let mut total := 0
  let mut days := 0
  for feet in log do
    if days == 7 then break
    total := total + feet
    days := days + 1
  return total

def daysToLift (start increase goal : Nat) : Nat := Id.run do
  let mut lift := start
  let mut days := 0
  while lift < goal do
    lift := lift + increase
    days := days + 1
  return days

def firstGoodDay (log : List Nat) (threshold : Nat) : Option Nat := Id.run do
  let mut day := 1
  for feet in log do
    if feet >= threshold then return some day
    day := day + 1
  return none

def digPlan (start shifts : Nat) : List Nat := Id.run do
  let mut plan := []
  for shift in 1...=shifts do
    let feet := start + 2 * (shift - 1)
    if shift % 4 == 0 then
      plan := plan ++ [feet / 2]
    else
      plan := plan ++ [feet]
  return plan

end DeepDig
