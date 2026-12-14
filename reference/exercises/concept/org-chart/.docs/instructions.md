# Instructions

A small company keeps its organisation chart as a tree.
At the top is the director.
Every person manages at most two people, who may in turn manage others:

```lean
inductive Team where
  | nobody
  | person (name : String) (salary : Nat) (left right : Team)
  deriving Repr, BEq
```

For example, Ada manages Bo and Di, and Bo manages Cy:

```text
.person "Ada" 9000
  (.person "Bo" 5000 (.person "Cy" 3000 .nobody .nobody) .nobody)
  (.person "Di" 5500 .nobody .nobody)
```

## 1. Count the people

Define `headcount`, a function that takes a team.
It returns how many people are in it.

```lean
#eval headcount (.person "Ada" 9000 (.person "Bo" 5000 (.person "Cy" 3000 .nobody .nobody) .nobody) (.person "Di" 5500 .nobody .nobody)) -- 4
#eval headcount .nobody -- 0
```

## 2. Count the levels

Define `levels`, a function that takes a team.
It returns the number of levels in the chart: the number of people on the longest path from the top down.

```lean
#eval levels (.person "Ada" 9000 (.person "Bo" 5000 (.person "Cy" 3000 .nobody .nobody) .nobody) (.person "Di" 5500 .nobody .nobody)) -- 3
#eval levels (.person "Ada" 9000 .nobody .nobody) -- 1
```

## 3. Add up the salaries

Define `payroll`, a function that takes a team.
It returns the sum of the salaries of all people in it.

```lean
#eval payroll (.person "Ada" 9000 (.person "Bo" 5000 (.person "Cy" 3000 .nobody .nobody) .nobody) (.person "Di" 5500 .nobody .nobody)) -- 22500
#eval payroll .nobody -- 0
```

## 4. List the names

Define `names`, a function that takes a team.
It returns the names of all people, with every manager before the people they manage, and the left team before the right one.

```lean
#eval names (.person "Ada" 9000 (.person "Bo" 5000 (.person "Cy" 3000 .nobody .nobody) .nobody) (.person "Di" 5500 .nobody .nobody)) -- ["Ada", "Bo", "Cy", "Di"]
#eval names .nobody -- []
```

## 5. Give everyone a raise

Define `giveRaise`, a function with two parameters:

1. an amount,
2. a team.

It returns the team with the amount added to everyone's salary.

```lean
#eval giveRaise 100 (.person "Ada" 9000 .nobody (.person "Di" 5500 .nobody .nobody)) == .person "Ada" 9100 .nobody (.person "Di" 5600 .nobody .nobody) -- true
#eval giveRaise 100 .nobody -- OrgChart.Team.nobody
```
