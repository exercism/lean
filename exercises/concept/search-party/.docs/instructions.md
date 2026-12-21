# Instructions

Four galleries open off the landing in front of the vault door, each lined with niches from floor to ceiling.
Sefa wants to know what the Builders left in them before anyone goes further, and one searcher would need a day.
There are four of you, so every gallery gets its own searcher, and all of them search at the same time.

A gallery is a `List String` that says what is in each of its niches, and an empty niche is `"empty"`.

## 1. Search a gallery

Define `survey`, a function that takes a gallery.
It returns a task that gives the number of niches that are not empty.

```lean
#eval (survey ["lamp", "empty", "plate", "empty"]).get -- 2
#eval (survey ["empty", "empty"]).get -- 0
```

## 2. Search every gallery

Define `surveyAll`, a function that takes a list of galleries.
It returns the number of niches that are not empty in each gallery, in the order of the list.
Every gallery is searched in a task of its own, and all the tasks are started before the function waits for any of them.

```lean
#eval surveyAll [["lamp", "empty"], ["empty"], ["plate", "gear", "lens"]] -- [1, 0, 3]
#eval surveyAll [] -- []
```

## 3. Write the report

Define `report`, a function with two parameters:

1. the name of a searcher,
2. a task that gives the number of things that the searcher found.

It returns a task that gives a line for Sefa's notes: the name, then `" found "`, then the number.
It does not wait for the searcher: the line is ready when the number is.

```lean
#eval (report "Tobin" (survey ["lamp", "empty", "plate"])).get -- "Tobin found 2"
#eval (report "Brann" (Task.pure 0)).get -- "Brann found 0"
```

## 4. Hear everyone out

A gallery is dark, and a search can go wrong.
From now on, a searcher is an `IO` action that returns a word on what the searcher saw, or throws an error.

Define `muster`, a function that takes a list of searchers.
It returns an action that runs every searcher in a task of its own, all at the same time, and returns their words in the order of the list.
In place of the word of a searcher that threw an error, it returns `"lost: "` followed by the error message.

```lean
#eval muster [pure "nothing but dust", pure "a brass gear"]
-- ["nothing but dust", "a brass gear"]
#eval muster [pure "a cracked lens", throw (IO.userError "the lamp went out")]
-- ["a cracked lens", "lost: the lamp went out"]
```

## 5. Call the roll

Define `stragglers`, a function that takes a list of pairs: the name of a searcher, and the task of that searcher.
It returns an action that returns the names of the searchers whose task has not finished yet, in the order of the list.
It never waits for a task.

```lean
def rollCall : IO (List String) := do
  let whistle ← IO.Promise.new (α := Nat)
  let names ← stragglers [("Tobin", Task.pure 3), ("Brann", whistle.result!), ("Sefa", Task.pure 0)]
  whistle.resolve 5
  return names

#eval rollCall -- ["Brann"]
#eval stragglers [("Tobin", Task.pure 3), ("Sefa", Task.pure 0)] -- []
```
