# Instructions

Where the rails end, the Builders' tunnels begin, and from there you walk.
A tunnel has no landmarks, so Tobin counts paces on a brass tally, as he has done for twenty years of guiding caravans, and writes the count down every evening.
His notes are a list of daily pace counts, starting with the first day.

Write every function with a tail recursive helper that uses one or more accumulators.

## 1. Count all paces

Define `totalPaces`, a function that takes a list of daily pace counts.
It returns the total number of paces.

```lean
#eval totalPaces [4000, 6500, 3000] -- 13500
#eval totalPaces []                 -- 0
```

## 2. Find the best day

Define `bestDay`, a function that takes a list of daily pace counts.
It returns the highest daily pace count, or `0` for an empty list.

```lean
#eval bestDay [4000, 6500, 3000] -- 6500
#eval bestDay []                 -- 0
```

## 3. Reach a chamber

Ilva's journal gives the distance to each chamber in paces from the end of the rails.

Define `daysToGoal`, a function with two parameters: a list of daily pace counts, and a distance in paces.
It returns after how many days the total number of paces first reached that distance, or `none` if it never did.

```lean
#eval daysToGoal [4000, 6500, 3000] 10000 -- some 2
#eval daysToGoal [4000, 6500, 3000] 20000 -- none
```

## 4. Find the longest streak

Tobin calls a day a good day when the crew walks at least a set number of paces.
A streak is a run of good days, one right after the other.

Define `longestStreak`, a function with two parameters: a list of daily pace counts, and the number of paces that makes a good day.
It returns the number of days in the longest streak.

```lean
#eval longestStreak [8000, 9000, 2000, 8500, 9500, 10000] 8000 -- 3
#eval longestStreak [1000, 2000] 8000                          -- 0
```
