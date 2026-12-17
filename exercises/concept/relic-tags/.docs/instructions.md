# Instructions

At the foot of the hoist lies the inner vault, and it holds no gold: it holds instruments, shelf upon shelf of them, and any one of them may be what Ilva came for.
Sefa will not let a single find be moved before it has a tag, numbered with her brass stamp, which moves on by one each time it is pressed.
The state of the stamp is the number of the next tag.

## 1. Stamp a tag

Define `nextTag`, a computation in `StateM Nat`.
It returns the number of the next tag, and moves the stamp on to the following number.

```lean
#eval nextTag.run 5  -- (5, 6)
#eval nextTag.run 99 -- (99, 100)
```

## 2. Stamp several tags

Define `issueTags`, a function that takes a number of tags.
It returns a computation in `StateM Nat` that stamps that many tags, and returns their numbers in order.

```lean
#eval (issueTags 3).run 10 -- ([10, 11, 12], 13)
#eval (issueTags 0).run 10 -- ([], 10)
```

## 3. Label the finds

Define `labelFinds`, a function that takes a list of the names of finds.
It returns a computation in `StateM Nat` that gives each find a tag, in order, and returns a label `"<name>: <tag>"` for each of them.

```lean
#eval (labelFinds ["dial", "prism"]).run 1 -- (["dial: 1", "prism: 2"], 3)
#eval (labelFinds []).run 8                -- ([], 8)
```

## 4. Run a day

Define `runDay`, a pure function with two parameters:

1. the number of the first tag of the day,
2. the names of the day's finds.

It returns the labels of the finds, together with the number of the next tag for the following day.

```lean
#eval runDay 1 ["dial", "prism", "gear"] -- (["dial: 1", "prism: 2", "gear: 3"], 4)
#eval runDay 40 ["key"]                  -- (["key: 40"], 41)
```
