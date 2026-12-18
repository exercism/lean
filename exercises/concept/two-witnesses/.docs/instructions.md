# Instructions

Two people were at the harbor gate of Saltmere on the night Ilva left: the lamplighter and the fishmonger.
You question them both, and write down every answer as true or false.
Now you have to decide what their accounts are worth.

## 1. Check that a witness is credible

Define `isCredible`, a function with two `Bool` parameters, `wasAtGate` and `sawClearly`.
The function returns `true` only when both are `true`.

```lean
#eval isCredible true true  -- true
#eval isCredible true false -- false
```

## 2. Check that a witness is worth a second visit

A witness who knew Ilva, or who lives near the workshop, may remember more later.

Define `worthAsking`, a function with two `Bool` parameters, `knewIlva` and `livesNearby`.
The function returns `true` when at least one of them is `true`.

```lean
#eval worthAsking true false  -- true
#eval worthAsking false false -- false
```

## 3. Check whether Ilva left alone

Each witness tells you whether Ilva had company.

Define `leftAlone`, a function with one `Bool` parameter, `hadCompany`.
It returns the opposite of `hadCompany`.

```lean
#eval leftAlone true  -- false
#eval leftAlone false -- true
```

## 4. Check that two accounts agree

You ask both witnesses the same question: was Ilva carrying her map case?
Each answer is `true` for "yes" and `false` for "no".

Define `accountsAgree`, a function with two `Bool` parameters, `firstAnswer` and `secondAnswer`.
It returns `true` when both witnesses gave the same answer.

```lean
#eval accountsAgree true true  -- true
#eval accountsAgree true false -- false
```

## 5. Check that only one witness saw her

The gate lamp went out as Ilva passed, so at most one of the two can have seen her face.
If both say they did, or neither does, you have learned nothing.

Define `onlyOneSawHer`, a function with two `Bool` parameters, `lamplighterSaw` and `fishmongerSaw`.
It returns `true` only when exactly one of them is `true`.

```lean
#eval onlyOneSawHer true false -- true
#eval onlyOneSawHer true true  -- false
```
