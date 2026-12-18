# Instructions

The third lead, the forge, lies behind a rockfall that fills the passage from wall to wall.
There is no way around it, so the crew digs, and you keep the dig log: the number of feet cleared each day, with `0` for a day on which nobody could dig.

## 1. Add up the first week

Define `firstWeekDug`, a function that takes the dig log.
It returns the number of feet cleared in the first seven days of the log, or on all its days if the log is shorter.

```lean
#eval firstWeekDug [5, 0, 3, 4, 6, 0, 8, 10] -- 26
#eval firstWeekDug [4, 0, 4]                 -- 8
```

## 2. Wait for the winch

In the middle of the fall lies a slab that no pick will break.
Brann builds a winch from the parts of a mine cart, and every day he adds to it, so that it lifts more than the day before.

Define `daysToLift`, a function with three parameters:

1. the weight that the winch lifts today, in stone,
2. how many stone more it lifts each day (at least `1`),
3. the weight of the slab, in stone.

It returns how many days it takes until the winch lifts at least the weight of the slab.

```lean
#eval daysToLift 10 2 21 -- 6
#eval daysToLift 25 3 20 -- 0
```

## 3. Find the first good day

Define `firstGoodDay`, a function with two parameters:

1. the dig log,
2. the number of feet that makes a good day.

It returns the number of the first day on which at least that many feet were cleared, counting from day `1`, or `none` if there is no such day.

```lean
#eval firstGoodDay [5, 0, 12, 15] 10 -- some 3
#eval firstGoodDay [5, 8] 10         -- none
```

## 4. Plan the shifts

Tobin plans the shifts for the rest of the dig.
The first shift clears a given number of feet, and each shift after that is planned `2` feet longer than the one before, as the crew learns the rock.
Every fourth shift is a shoring shift: half of it goes into propping up the roof, so it clears only half of its planned feet, rounded down.

Define `digPlan`, a function with two parameters:

1. the number of feet for the first shift,
2. the number of shifts to plan.

It returns the list of the feet to clear, one number per shift.

```lean
#eval digPlan 10 5 -- [10, 12, 14, 8, 18]
#eval digPlan 10 0 -- []
```
