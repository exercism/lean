namespace MarathonTraining

def firstWeekDistance (runs : List Nat) : Nat := Id.run do
  let mut total := 0
  let mut days := 0
  for km in runs do
    if days == 7 then break
    total := total + km
    days := days + 1
  return total

def weeksToGoal (start increase goal : Nat) : Nat := Id.run do
  let mut distance := start
  let mut weeks := 0
  while distance < goal do
    distance := distance + increase
    weeks := weeks + 1
  return weeks

def firstLongRun (runs : List Nat) (threshold : Nat) : Option Nat := Id.run do
  let mut day := 1
  for km in runs do
    if km >= threshold then return some day
    day := day + 1
  return none

def trainingPlan (start weeks : Nat) : List Nat := Id.run do
  let mut plan := []
  for week in 1...=weeks do
    let distance := start + 2 * (week - 1)
    if week % 4 == 0 then
      plan := plan ++ [distance / 2]
    else
      plan := plan ++ [distance]
  return plan

end MarathonTraining
