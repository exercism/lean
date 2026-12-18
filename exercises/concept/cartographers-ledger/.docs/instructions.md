# Instructions

You are the apprentice of Ilva Quill, the mapmaker of Saltmere.
This morning the workshop is empty: Ilva is gone, her journal lies open on the desk, and the strongbox feels lighter than it should.
Before you raise the alarm, you open her ledger to work out how much money ought to be there.

All amounts are in copper coins.

The `#eval` lines below show the value you should get.
You can only see this if you run Lean locally.
The online editor does not show `#eval` output.

## 1. Note the price of a map

Ilva sells every map at the same price.

Define the constant `mapPrice`, the price of one map.
The ledger says that a map costs `50` coppers.

```lean
#eval mapPrice -- 50
```

## 2. Calculate the takings

Define `takings`, a function that takes the number of maps sold.
It returns how much money those maps brought in.

```lean
#eval takings 10 -- 500
#eval takings 0  -- 0
```

## 3. Calculate what the strongbox should hold

The ledger also lists what the workshop spent on ink, vellum and lamp oil.

Define `balance`, a function with two parameters, the number of maps sold and the expenses.
It returns how much money should be left in the strongbox after paying those expenses.

```lean
#eval balance 10 30 -- 470
#eval balance 0 0   -- 0
```
