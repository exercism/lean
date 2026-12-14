# Instructions

You are training for your first marathon.
Your training log has the distance you ran each day, in kilometres, with `0` for a rest day.

## 1. Find your longest streak

Define `longestStreak`, a function that takes the list of daily distances.
It returns the largest number of days in a row on which you ran.

```lean
#eval longestStreak [5, 0, 3, 4, 6, 0, 8] -- 3
#eval longestStreak [0, 0]                -- 0
```

## 2. Count the weeks to your goal

Every week you do one long run, and each week it is longer by the same number of kilometres.

Define `weeksToGoal`, a function with three parameters:

1. the distance of this week's long run,
2. how many kilometres it grows each week (at least `1`),
3. the goal distance.

It returns how many weeks it takes until the long run reaches at least the goal distance.

```lean
#eval weeksToGoal 10 2 21 -- 6
#eval weeksToGoal 25 3 20 -- 0
```

## 3. Find your first long run

Define `firstLongRun`, a function with two parameters:

1. the list of daily distances,
2. the distance that counts as a long run.

It returns the number of the first day with a run of at least that distance, counting from day `1`, or `none` if there is no such day.

```lean
#eval firstLongRun [5, 0, 12, 15] 10 -- some 3
#eval firstLongRun [5, 8] 10         -- none
```

## 4. Plan your weeks

Your coach plans the long runs for the coming weeks.
The first week's long run is a given distance, and each week after that it is `2` kilometres longer.
Every fourth week is a recovery week, in which you run only half of that week's distance, rounded down.

Define `trainingPlan`, a function with two parameters:

1. the distance of the first week's long run,
2. the number of weeks to plan.

It returns the list of the long run distances, one per week.

```lean
#eval trainingPlan 10 5 -- [10, 12, 14, 8, 18]
#eval trainingPlan 10 0 -- []
```
