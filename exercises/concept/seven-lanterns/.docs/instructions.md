# Instructions

The door opens on a round hall, and in the middle of it, under a dome of glass, stands the Arbiter.
Around it is a ring of exactly seven lanterns, and at the foot of each lie the offerings of everyone who came here before you.
A lantern is a `Fin 7`: `0` is the lantern of Dawn, and `6` is the lantern of the Star.
The offerings are a `Vector` of seven lists, one for each lantern.

## 1. Name a lantern

The names of the seven lanterns, in order, are Dawn, Tide, Ember, Stone, Wind, Dusk and Star.

Define `lanternName`, a function that takes a lantern.
It returns its name, from `"Dawn"` to `"Star"`.

```lean
#eval lanternName 0 -- "Dawn"
#eval lanternName 6 -- "Star"
```

## 2. Walk to the next lantern

Define `nextLantern`, a function that takes a lantern.
It returns the lantern after it in the ring, where the lantern after Star is Dawn.

```lean
#eval nextLantern 2 -- 3
#eval nextLantern 6 -- 0
```

## 3. Leave an offering

Define `addOffering`, a function with three parameters:

1. the offerings of the ring,
2. a lantern,
3. an offering.

It returns the offerings of the ring, with the new one added at the end of that lantern's list.

```lean
#eval addOffering #v[[], ["coin"], [], [], [], [], []] 1 "salt" -- #v[[], ["coin", "salt"], [], [], [], [], []]
#eval addOffering #v[[], [], [], [], [], [], []] 6 "oil"        -- #v[[], [], [], [], [], [], ["oil"]]
```

## 4. Read a lantern number

Ilva's journal refers to the lanterns by plain numbers, as `Nat` values, and not every number in it is a lantern.

Define `toLantern`, a function that takes a number, as a `Nat`.
It returns the lantern with that number as a `Fin 7`, or `none` if there is no such lantern.

```lean
#eval toLantern 1 -- some 1
#eval toLantern 9 -- none
```
