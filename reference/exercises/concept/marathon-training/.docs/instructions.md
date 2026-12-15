# Instructions

You are training for your first marathon.
Your training log has the distance you ran each day, in kilometers, with `0` for a rest day.

## 1. Add up your first week

Define `firstWeekDistance`, a function that takes the list of daily distances.
It returns the distance you ran in the first seven days of the log, or on all its days if the log is shorter.

```lean
#eval firstWeekDistance [5, 0, 3, 4, 6, 0, 8, 10] -- 26
#eval firstWeekDistance [4, 0, 4]                 -- 8
```

## 2. Count the weeks to your goal

Every week you do one long run, and each week it is longer by the same number of kilometers.

Define `weeksToGoal`, a function with three parameters:

1. the distance of this week's long run,
2. how many kilometers it grows each week (at least `1`),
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
The first week's long run is a given distance, and each week after that it is `2` kilometers longer.
Every fourth week is a recovery week, in which you run only half of that week's distance, rounded down.

Define `trainingPlan`, a function with two parameters:

1. the distance of the first week's long run,
2. the number of weeks to plan.

It returns the list of the long run distances, one per week.

```lean
#eval trainingPlan 10 5 -- [10, 12, 14, 8, 18]
#eval trainingPlan 10 0 -- []
```
