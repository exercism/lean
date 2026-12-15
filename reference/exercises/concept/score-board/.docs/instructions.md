# Instructions

Your school is running a football tournament, and you are keeping the score board.
The board is a `Std.HashMap String Nat` from team names to points.

## 1. Add a team

Define `addPlayer`, a function with two parameters:

1. the board,
2. the name of a team.

It returns the board with the team added with `0` points.
A team that is already on the board keeps its points.

```lean
#eval (addPlayer {} "Owls")["Owls"]?                                 -- some 0
#eval (addPlayer (Std.HashMap.ofList [("Owls", 6)]) "Owls")["Owls"]? -- some 6
```

## 2. Show a team's score

Define `scoreLine`, a function with two parameters:

1. the board,
2. the name of a team.

It returns a line for the screen: `"<team>: <points>"`, or `"<team>: not playing"` if the team is not on the board.

```lean
#eval scoreLine (Std.HashMap.ofList [("Owls", 6)]) "Owls"  -- "Owls: 6"
#eval scoreLine (Std.HashMap.ofList [("Owls", 6)]) "Foxes" -- "Foxes: not playing"
```

## 3. Record a match

A win is worth `3` points, a draw is worth `1` point to each team, and a loss is worth nothing.

Define `recordMatch`, a function with five parameters:

1. the board,
2. the name of the home team,
3. the name of the away team,
4. the goals of the home team,
5. the goals of the away team.

It returns the board with the points of the match added.
A team that was not on the board yet is added.

```lean
#eval (recordMatch (Std.HashMap.ofList [("Owls", 6), ("Foxes", 1)]) "Owls" "Foxes" 2 1)["Owls"]?  -- some 9
#eval (recordMatch (Std.HashMap.ofList [("Owls", 6), ("Foxes", 1)]) "Owls" "Foxes" 0 0)["Foxes"]? -- some 2
```

## 4. Count all points

Define `totalPoints`, a function that takes the board.
It returns the total number of points of all teams.

```lean
#eval totalPoints (Std.HashMap.ofList [("Owls", 6), ("Foxes", 1)]) -- 7
#eval totalPoints {}                                               -- 0
```
