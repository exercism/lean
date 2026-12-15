# Instructions

A small company keeps its organization chart as a tree.
At the top is the director.
Every person manages at most two people, who may in turn manage others.

## 1. Define the chart

Define a type `Team`, with two constructors:

- `nobody`, for an empty place in the chart,
- `person`, with a name (a `String`), a salary (a `Nat`), and two teams: the left one and the right one, which that person manages.

The tests show values of the type and compare them with `==`, so the type needs `deriving Repr, BEq`.
Name it exactly `Team`, and define it above the functions that use it: Lean does not report a misspelled or misplaced type name as unknown, but quietly treats it as a type variable, and the errors then appear in other places.

For example, Ada manages Bo and Di, and Bo manages Cy:

```lean
def company : Team :=
  .person "Ada" 9000
    (.person "Bo" 5000 (.person "Cy" 3000 .nobody .nobody) .nobody)
    (.person "Di" 5500 .nobody .nobody)
```

## 2. Count the people

Define `headcount`, a function that takes a team.
It returns how many people are in it.

```lean
#eval headcount company -- 4
#eval headcount .nobody -- 0
```

## 3. Count the levels

Define `levels`, a function that takes a team.
It returns the number of levels in the chart: the number of people on the longest path from the top down.

```lean
#eval levels company -- 3
#eval levels (.person "Ada" 9000 .nobody .nobody) -- 1
```

## 4. Add up the salaries

Define `payroll`, a function that takes a team.
It returns the sum of the salaries of all people in it.

```lean
#eval payroll company -- 22500
#eval payroll .nobody -- 0
```

## 5. List the names

Define `names`, a function that takes a team.
It returns the names of all people, with every manager before the people they manage, and the left team before the right one.

```lean
#eval names company -- ["Ada", "Bo", "Cy", "Di"]
#eval names .nobody -- []
```

## 6. Give everyone a raise

Define `giveRaise`, a function with two parameters:

1. an amount,
2. a team.

It returns the team with the amount added to everyone's salary.

```lean
#eval payroll (giveRaise 100 company) -- 22900
#eval giveRaise 100 .nobody -- OrgChart.Team.nobody
```
