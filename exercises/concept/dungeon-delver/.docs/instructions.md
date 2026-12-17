# Instructions

The scout comes back with a map of what lies under the star hall: a row of small numbered rooms.
The Builders kept their gold in rooms like these, and someone has been through them not long ago.
Some rooms still hold a pile of coins, some are empty, and some doors will not open at all.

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

## 2. Write the map note

You add a note to the map for every room you have searched.

Define `mapNote`, a function that takes a room number.
It returns `"room <room>: <gold> gold"`, or `"room <room>: empty"` for an empty room.

```lean
#eval mapNote 3 -- "room 3: 120 gold"
#eval mapNote 4 -- "room 4: empty"
```

## 3. Count the gold

The expedition's ledger has a line for every room, with `0` for an empty one.

Define `goldOrZero`, a function that takes a room number.
It returns the gold in that room, or `0` for an empty room.

```lean
#eval goldOrZero 1 -- 50
#eval goldOrZero 2 -- 0
```

## 4. Use a lucky charm

Tobin swears by a charm from the marsh that doubles any gold its bearer finds.
Even Tobin admits that it cannot create gold in an empty room.

Define `withCharm`, a function that takes a room number.
It returns the gold found in that room with the charm, or `none` for an empty room.

```lean
#eval withCharm 7 -- some 10
#eval withCharm 2 -- none
```

## 5. Open a door

Each door leads to a room.
The exercise file already defines `roomBehind`, a function that takes a door number and returns the room behind that door, or `none` for a door that will not open.

Define `treasureBehind`, a function that takes a door number.
It returns the gold in the room behind that door, or `none` when the door will not open or the room is empty.

```lean
#eval treasureBehind 1 -- some 120
#eval treasureBehind 2 -- none
#eval treasureBehind 9 -- none
```

## 6. Search two rooms

You search one room, and only search a second room if the first one is empty.

Define `firstTreasure`, a function that takes two rooms: the room searched first, and the room searched second.
It returns the gold found by this search, or `none` when both rooms are empty.

```lean
#eval firstTreasure 4 7 -- some 5
#eval firstTreasure 1 7 -- some 50
#eval firstTreasure 2 4 -- none
```
