# Instructions

You are building a weekly planner.
A week has exactly seven days, so the planner stores a `Vector` of seven lists of tasks, one per day, from Monday to Sunday.
Days are `Fin 7` values: `0` is Monday, and `6` is Sunday.

## 1. Name a day

Define `dayName`, a function that takes a day.
It returns its English name, from `"Monday"` to `"Sunday"`.

```lean
#eval dayName 0 -- "Monday"
#eval dayName 6 -- "Sunday"
```

## 2. Go to the next day

Define `nextDay`, a function that takes a day.
It returns the day after it, where the day after Sunday is Monday.

```lean
#eval nextDay 2 -- 3
#eval nextDay 6 -- 0
```

## 3. Add a task

Define `addTask`, a function with three parameters:

1. a plan,
2. a day,
3. a task.

It returns the plan with the task added at the end of that day's list.

```lean
#eval addTask #v[[], ["gym"], [], [], [], [], []] 1 "read" -- #v[[], ["gym", "read"], [], [], [], [], []]
#eval addTask #v[[], [], [], [], [], [], []] 6 "rest"      -- #v[[], [], [], [], [], [], ["rest"]]
```

## 4. Look up a day by number

The planner's search box gives day numbers as plain `Nat` values, which may be out of range.

Define `tasksOn`, a function with two parameters:

1. a plan,
2. a day number, as a `Nat`.

It returns the tasks of that day, or `none` if there is no such day.

```lean
#eval tasksOn #v[[], ["gym"], [], [], [], [], []] 1 -- some ["gym"]
#eval tasksOn #v[[], ["gym"], [], [], [], [], []] 9 -- none
```
