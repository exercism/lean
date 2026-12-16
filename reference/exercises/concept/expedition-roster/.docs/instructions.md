# Instructions

There are four of you now: Tobin, Sefa, Brann, who came after his lens, and you.
An expedition that means to go below ground keeps a roster, so that it knows at every moment who is fit to go on.
Keeping it falls to you.

## 1. Define the roster entry

Define a structure `Member`, with these four fields, in this order:

- `name`, a `String`,
- `rank`, a `Nat`, which is `1` by default,
- `stamina`, a `Nat`, which is `100` by default,
- `coins`, a `Nat`, which is `0` by default.

The tests show values of the structure and compare them with `==`, so the structure needs `deriving Repr, BEq`.
Name it exactly `Member`, and define it above the functions that use it: Lean does not report a misspelled or misplaced type name as unknown, but quietly treats it as a type variable, and the errors then appear in other places.

```lean
#eval ({ name := "Tobin" } : Member).stamina -- 100
#eval ({ name := "Tobin", coins := 5 } : Member).coins -- 5
```

## 2. Enlist a member

A new member starts with the default values for every field except their name.

Define `enlist`, a function that takes a name.
It returns a new member with that name.

```lean
#eval (enlist "Tobin").rank -- 1
#eval (enlist "Tobin").name -- "Tobin"
```

## 3. Have a hard day

A hard day costs a member some stamina, which never goes below `0`.

Define `tire`, a function with two parameters: a member and the stamina the day cost.
It returns the member after that day.

```lean
#eval (tire (enlist "Tobin") 30).stamina  -- 70
#eval (tire (enlist "Tobin") 150).stamina -- 0
```

## 4. Promote a member

The highest stamina a member can have is `90` plus `10` times their rank.
When a member is promoted, their rank goes up by one, and their stamina is restored to the highest stamina for the new rank.

Define `promote`, a function that takes a member.
It returns the member after the promotion.

```lean
#eval (promote (enlist "Tobin")).rank    -- 2
#eval (promote (enlist "Tobin")).stamina -- 110
```

## 5. Buy a tonic

Brann sells a tonic of his own making: it costs `10` coins and restores `25` stamina, but never above the highest stamina for the member's rank.
A member without enough coins cannot buy a tonic, and stays unchanged.

Define `buyTonic`, a function that takes a member.
It returns the member after trying to buy a tonic.

```lean
#eval buyTonic { name := "Tobin", stamina := 50, coins := 15 } -- { name := "Tobin", rank := 1, stamina := 75, coins := 5 }
#eval buyTonic { name := "Tobin", stamina := 90, coins := 15 } -- { name := "Tobin", rank := 1, stamina := 100, coins := 5 }
#eval buyTonic { name := "Tobin", stamina := 50, coins := 5 }  -- { name := "Tobin", rank := 1, stamina := 50, coins := 5 }
```
