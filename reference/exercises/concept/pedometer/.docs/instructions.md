# Instructions

Your new pedometer counts your steps every day.
It gives you a list of daily step counts, starting with the first day.

Write every function with a tail recursive helper that uses one or more accumulators.

## 1. Count all steps

Define `totalSteps`, a function that takes a list of daily step counts.
It returns the total number of steps.

```lean
#eval totalSteps [4000, 6500, 3000] -- 13500
#eval totalSteps []                 -- 0
```

## 2. Find the best day

Define `bestDay`, a function that takes a list of daily step counts.
It returns the highest daily step count, or `0` for an empty list.

```lean
#eval bestDay [4000, 6500, 3000] -- 6500
#eval bestDay []                 -- 0
```

## 3. Reach a goal

Define `daysToGoal`, a function with two parameters: a list of daily step counts, and a goal.
It returns after how many days the total number of steps first reached the goal, or `none` if it never did.

```lean
#eval daysToGoal [4000, 6500, 3000] 10000 -- some 2
#eval daysToGoal [4000, 6500, 3000] 20000 -- none
```

## 4. Find the longest streak

A streak is a run of consecutive days where you walked at least the number of steps of your daily goal.

Define `longestStreak`, a function with two parameters: a list of daily step counts, and a daily goal.
It returns the number of days in the longest streak.

```lean
#eval longestStreak [8000, 9000, 2000, 8500, 9500, 10000] 8000 -- 3
#eval longestStreak [1000, 2000] 8000                          -- 0
```
