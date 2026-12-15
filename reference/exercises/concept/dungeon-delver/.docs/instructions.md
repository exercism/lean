# Instructions

You are writing a game where the player explores a dungeon.
The rooms of the dungeon are numbered, and some of them hold a pile of gold.

## 1. Find the treasure

There is gold in three rooms:

- room `1` has `50` gold,
- room `3` has `120` gold,
- room `7` has `5` gold.

Every other room is empty.

Define `treasureIn`, a function that takes a room number.
It returns the gold in that room, or `none` for an empty room.

```lean
#eval treasureIn 3 -- some 120
#eval treasureIn 4 -- none
```

## 2. Count the gold

The score board shows how much gold a room holds, with `0` for an empty room.

Define `goldOrZero`, a function that takes a room number.
It returns the gold in that room, or `0` for an empty room.

```lean
#eval goldOrZero 1 -- 50
#eval goldOrZero 2 -- 0
```

## 3. Use a lucky charm

A lucky charm doubles any gold found in a room.
It cannot create gold in an empty room.

Define `withCharm`, a function that takes a room number.
It returns the gold found in that room with a lucky charm, or `none` for an empty room.

```lean
#eval withCharm 7 -- some 10
#eval withCharm 2 -- none
```

## 4. Open a locked door

Some doors are locked, and their key is hidden in a room.
The exercise file already defines `keyRoom`, a function that takes a door number and returns the room where its key is, or `none` when nobody knows.

Behind a door, you find the gold of the room where its key was.

Define `treasureBehind`, a function that takes a door number.
It returns the gold you find behind that door, or `none` when the key cannot be found or its room is empty.

```lean
#eval treasureBehind 1 -- some 120
#eval treasureBehind 2 -- none
#eval treasureBehind 9 -- none
```

## 5. Search two rooms

The player searches one room, and only searches a second room if the first one is empty.

Define `firstTreasure`, a function with two parameters, the first room and the second room.
It returns the gold found by this search, or `none` when both rooms are empty.

```lean
#eval firstTreasure 4 7 -- some 5
#eval firstTreasure 1 7 -- some 50
#eval firstTreasure 2 4 -- none
```
