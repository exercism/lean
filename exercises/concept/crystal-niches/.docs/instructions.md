# Instructions

Behind the rockfall, the passage opens into a gallery that needs no lamps.
Its light comes from crystals that stand in a row of niches along the wall, and many of the niches are empty: someone has carried crystals away, and not long ago.
A row is an array of `Bool`: `true` for a niche that holds a crystal, and `false` for an empty niche.
Niches are numbered from `0`.

## 1. Look into a niche

Define `nicheAt`, a function with two parameters:

1. a row,
2. the number of a niche.

It returns `"full"` or `"empty"`, or `"no such niche"` if the row is too short.

```lean
#eval nicheAt #[true, false, true] 1 -- "empty"
#eval nicheAt #[true, false, true] 7 -- "no such niche"
```

## 2. Fill a niche

Under a bench, Sefa finds a crate of loose crystals, and the gallery grows brighter with each one you put back.

Define `fill`, a function with two parameters:

1. a row,
2. the number of a niche.

It returns the row with a crystal in that niche.
If there is no such niche, the row is unchanged.

```lean
#eval fill #[true, false, true] 1 -- #[true, true, true]
#eval fill #[true, false, true] 5 -- #[true, false, true]
```

## 3. Count the empty niches

Define `emptyNiches`, a function that takes a row.
It returns how many niches in the row are empty.

```lean
#eval emptyNiches #[true, false, false, true] -- 2
#eval emptyNiches #[]                         -- 0
```

## 4. Find the best niche

A crystal lights the gallery best from the middle of its row.
The middle niche has the number of niches in the row divided by `2`.

Define `bestEmptyNiche`, a function that takes a row.
It returns the number of the empty niche closest to the middle niche, or `none` if no niche is empty.
When two empty niches are equally close, it returns the one with the lower number.

```lean
#eval bestEmptyNiche #[true, false, false, true, false] -- some 2
#eval bestEmptyNiche #[false, true, true, true, false]  -- some 0
#eval bestEmptyNiche #[true, true]                      -- none
```
