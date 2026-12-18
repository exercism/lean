# Instructions

You are writing the app that a club's bouncer uses at the door.
Guests type in their age, which may be anything at all, so the app first checks that it is a real age: no person is older than `130`.

```lean
abbrev Age := { n : Nat // n ≤ 130 }
```

## 1. Check an age

Define `mkAge`, a function that takes a number.
It returns the number as an `Age`, or `none` if it is larger than `130`.

```lean
#eval mkAge 30  -- some 30
#eval mkAge 200 -- none
```

## 2. Check for adults

Define `isAdult`, a function that takes an age.
It returns whether the age is at least `18`.

```lean
#eval isAdult ⟨30, by decide⟩ -- true
#eval isAdult ⟨16, by decide⟩ -- false
```

## 3. Have a birthday

Define `birthday`, a function that takes an age.
It returns the age one year later, or `none` if that would be larger than `130`.

```lean
#eval birthday ⟨30, by decide⟩  -- some 31
#eval birthday ⟨130, by decide⟩ -- none
```

## 4. Let guests in

Define `admit`, a function that takes a list of guests, each a pair of a name and the age they typed.
It returns the names of the guests whose age is a real age of an adult, in the same order.

```lean
#eval admit [("Ana", 30), ("Ben", 16), ("Cleo", 250), ("Dara", 18)] -- ["Ana", "Dara"]
#eval admit [] -- []
```

## 5. Charge the entry fee

The exercise file already defines `fees`, a `Vector Nat 131` with the entry fee for every real age, from `0` to `130`.

Define `entryFee`, a function that takes an age.
It returns the fee for that age, read from `fees`.
Because an `Age` is never larger than `130`, the lookup cannot fail, so the result is a plain `Nat`, not an `Option`.

```lean
#eval entryFee ⟨30, by decide⟩ -- 20
#eval entryFee ⟨70, by decide⟩ -- 5
```
