# Instructions

You are writing a program to keep track of the characters in a role-playing game.

## 1. Define the character sheet

Define a structure `Character`, with these four fields, in this order:

- `name`, a `String`,
- `level`, a `Nat`, which is `1` by default,
- `health`, a `Nat`, which is `100` by default,
- `gold`, a `Nat`, which is `0` by default.

The tests show values of the structure and compare them with `==`, so the structure needs `deriving Repr, BEq`.
Name it exactly `Character`, and define it above the functions that use it: Lean does not report a misspelled or misplaced type name as unknown, but quietly treats it as a type variable, and the errors then appear in other places.

```lean
#eval ({ name := "Ana" } : Character).health -- 100
#eval ({ name := "Ana", gold := 5 } : Character).gold -- 5
```

## 2. Create a new character

A new character starts with the default values for every field except its name.

Define `newCharacter`, a function that takes a name.
It returns a new character with that name.

```lean
#eval (newCharacter "Ana").level -- 1
#eval (newCharacter "Ana").name  -- "Ana"
```

## 3. Take damage

When a character is hit, its health goes down by the damage, but never below `0`.

Define `takeDamage`, a function with two parameters: a character and an amount of damage.
It returns the character after the hit.

```lean
#eval (takeDamage (newCharacter "Ana") 30).health  -- 70
#eval (takeDamage (newCharacter "Ana") 150).health -- 0
```

## 4. Level up

The highest health a character can have is `90` plus `10` times its level.
When a character levels up, its level goes up by one, and its health is restored to the highest health for the new level.

Define `levelUp`, a function that takes a character.
It returns the character after leveling up.

```lean
#eval (levelUp (newCharacter "Ana")).level  -- 2
#eval (levelUp (newCharacter "Ana")).health -- 110
```

## 5. Buy a potion

A potion costs `10` gold and heals `25` health, but never above the highest health for the character's level.
A character without enough gold cannot buy a potion, and stays unchanged.

Define `buyPotion`, a function that takes a character.
It returns the character after trying to buy a potion.

```lean
#eval buyPotion { name := "Ana", health := 50, gold := 15 } -- { name := "Ana", level := 1, health := 75, gold := 5 }
#eval buyPotion { name := "Ana", health := 90, gold := 15 } -- { name := "Ana", level := 1, health := 100, gold := 5 }
#eval buyPotion { name := "Ana", health := 50, gold := 5 }  -- { name := "Ana", level := 1, health := 50, gold := 5 }
```
