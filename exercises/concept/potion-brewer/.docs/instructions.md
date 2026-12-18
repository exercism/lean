# Instructions

The mule train's road ends at a crossroads inn, the Sleeping Griffin, and only one guide there knows the way through the Glass Marsh: Tobin Reed.
Tobin will take you, for a price that is not money: a remedy against marsh fever, strong enough to last the crossing.
The inn's herb-wife lends you her still and her recipe book.

Every potion has a potency, a whole number that says how strong it is.
Ingredients change the potency of a potion: one might add `3` to it, another might double it.
In the recipe book, an ingredient's effect is a function from the old potency to the new one, with the type `Nat → Nat`.

## 1. Add an ingredient twice

Define `applyTwice`, a function with two parameters: an effect, and a potency.
It returns the potency after adding the ingredient to the potion twice.

```lean
#eval applyTwice (· + 3) 10 -- 16
#eval applyTwice (· * 2) 5  -- 20
```

## 2. Make a booster

A booster is an ingredient that adds a fixed amount to the potency.

Define `boost`, a function that takes an amount.
It returns the effect of a booster of that amount.

```lean
#eval boost 5 10              -- 15
#eval applyTwice (boost 5) 10 -- 20
```

## 3. Brew with two ingredients

Define `brew`, a function with three parameters: the effect of the first ingredient, the effect of the second ingredient, and a potency.
It returns the potency after adding the first ingredient, and then the second.

```lean
#eval brew (boost 3) (· * 2) 10 -- 26
#eval brew (· * 2) (boost 3) 10 -- 23
```

## 4. Stabilize a potion

A remedy that is too strong does more harm than the fever.
A stabilizer is a vessel that holds an ingredient and keeps the potion's potency at or below a limit.

Define `stabilize`, a function with three parameters: a limit, an effect, and a potency.
It returns the potency after adding the ingredient, but never more than the limit.

```lean
#eval stabilize 50 (· * 10) 7   -- 50
#eval stabilize 50 (boost 10) 7 -- 17
```

Because of partial application, `stabilize 50 (· * 10)` is itself an effect, which you can use like any other ingredient.

```lean
#eval brew (stabilize 50 (· * 10)) (boost 1) 7 -- 51
```
