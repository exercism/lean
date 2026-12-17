# Instructions

A trapdoor in the floor of the archive opens on a cave that forks in two, and each of its passages forks again.
The Builders gave every chamber a name, scratched above its door, and a lamp that still holds some hours of oil.
Any of these passages might lead somewhere, so you draw the cave as a tree.

## 1. Draw the cave

Define a type `Cave`, with two constructors:

- `deadEnd`, for a passage that leads nowhere,
- `chamber`, with a name (a `String`), the hours of oil in its lamp (a `Nat`), and two caves: the one behind its left passage and the one behind its right passage.

The tests show values of the type and compare them with `==`, so the type needs `deriving Repr, BEq`.

For example, the Atrium leads to the Bindery and the Dome, and the Bindery leads to the Cellar:

```lean
def cave : Cave :=
  .chamber "Atrium" 90
    (.chamber "Bindery" 50 (.chamber "Cellar" 30 .deadEnd .deadEnd) .deadEnd)
    (.chamber "Dome" 55 .deadEnd .deadEnd)
```

## 2. Count the chambers

Define `chamberCount`, a function that takes a cave.
It returns how many chambers are in it.

```lean
#eval chamberCount cave     -- 4
#eval chamberCount .deadEnd -- 0
```

## 3. Measure the depth

Define `depth`, a function that takes a cave.
It returns the number of chambers on the longest way down from its entrance.

```lean
#eval depth cave                                     -- 3
#eval depth (.chamber "Atrium" 90 .deadEnd .deadEnd) -- 1
```

## 4. Add up the oil

Define `totalOil`, a function that takes a cave.
It returns the hours of oil in all its lamps together.

```lean
#eval totalOil cave     -- 225
#eval totalOil .deadEnd -- 0
```

## 5. Plan the route

Brann's scout will visit every chamber: each chamber before the chambers behind it, and everything behind a left passage before anything behind the right one.

Define `route`, a function that takes a cave.
It returns the names of all chambers, in the order in which the scout visits them.

```lean
#eval route cave     -- ["Atrium", "Bindery", "Cellar", "Dome"]
#eval route .deadEnd -- []
```

## 6. Refill the lamps

Tobin goes round with the oil can, and adds the same number of hours to every lamp.

Define `refill`, a function with two parameters:

1. a number of hours,
2. a cave.

It returns the cave with that many hours of oil added to every lamp.

```lean
#eval totalOil (refill 1 cave) -- 229
#eval refill 1 .deadEnd        -- ForkingTunnels.Cave.deadEnd
```
