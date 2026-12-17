# Instructions

The first lead on your list, the shaft, ends at a pair of rails.
The Builders hauled their ore on a railway, and a small engine still stands on it, coupled to a train of carts that Brann soon has moving.
Before anyone rides it into the hill, you check the train: a list of carts, with the cart behind the engine first.

The exercise file already defines a `Cart` structure:

```lean
structure Cart where
  cargo : String   -- what the cart carries
  weight : Nat     -- the weight of the cart, in stone
  hazardous : Bool -- whether the cargo is dangerous
  deriving Repr, BEq
```

In this exercise, write every function with recursion, without using the functions of `List` that already do the work.

## 1. Count the carts

Define `cartCount`, a function that takes a train.
It returns the number of carts in the train.

```lean
#eval cartCount [⟨"coal", 60, false⟩, ⟨"powder", 80, true⟩] -- 2
#eval cartCount []                                          -- 0
```

## 2. Weigh the train

The trestle over the first chasm is old, and Tobin wants to know what will roll across it.

Define `totalWeight`, a function that takes a train.
It returns the total weight of its carts, in stone.

```lean
#eval totalWeight [⟨"coal", 60, false⟩, ⟨"powder", 80, true⟩] -- 140
#eval totalWeight []                                          -- 0
```

## 3. Look for blasting powder

The miners left some carts loaded with blasting powder, and nobody will carry a lamp on a train that has one.

Define `hasHazard`, a function that takes a train.
It returns `true` when at least one cart carries dangerous cargo.

```lean
#eval hasHazard [⟨"coal", 60, false⟩, ⟨"powder", 80, true⟩] -- true
#eval hasHazard [⟨"coal", 60, false⟩]                       -- false
```

## 4. Find the heaviest cart

Define `heaviest`, a function that takes a train.
It returns the weight of its heaviest cart, or `none` for a train without carts.

```lean
#eval heaviest [⟨"coal", 60, false⟩, ⟨"powder", 80, true⟩, ⟨"timber", 30, false⟩] -- some 80
#eval heaviest []                                                                 -- none
```

## 5. Couple more carts

The crew and its packs need carts of their own, and Brann couples them behind the engine, in front of the rest.

Define `addCarts`, a function with three parameters: a number of carts, a cart, and a train.
It returns the train with that many copies of the cart added to its front.

```lean
#eval addCarts 2 ⟨"gravel", 50, false⟩ [⟨"coal", 60, false⟩]
-- [{ cargo := "gravel", weight := 50, hazardous := false },
--  { cargo := "gravel", weight := 50, hazardous := false },
--  { cargo := "coal", weight := 60, hazardous := false }]
#eval addCarts 0 ⟨"gravel", 50, false⟩ [⟨"coal", 60, false⟩]
-- [{ cargo := "coal", weight := 60, hazardous := false }]
```
