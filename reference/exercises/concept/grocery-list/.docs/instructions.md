# Instructions

Your family shares a grocery list.
Everyone adds what they need, and whoever goes to the shop buys the items in order.
The list is a `List String`, with the first item at the front.

## 1. Add an item

Items that need to be bought first go to the front of the list.
An item that is already on the list is not added again.

Define `addItem`, a function with two parameters: an item and a list.
It returns the list with the item added to the front, or the list unchanged when the item is already on it.

```lean
#eval addItem "milk" ["eggs", "bread"] -- ["milk", "eggs", "bread"]
#eval addItem "eggs" ["eggs", "bread"] -- ["eggs", "bread"]
```

## 2. Find the next item

Define `nextItem`, a function that takes a list.
It returns the first item on the list, or `"nothing to buy"` when the list is empty.

```lean
#eval nextItem ["eggs", "bread"] -- "eggs"
#eval nextItem []                -- "nothing to buy"
```

## 3. Describe the list

Your phone shows a short summary of the list:

- `"empty"` for an empty list,
- `"only "` followed by the item, for a list with one item,
- the two items joined by `" and "`, for a list with two items,
- the first item followed by `" and "`, the number of other items, and `" more"`, for longer lists.

Define `describe`, a function that takes a list.
It returns the summary of the list.

```lean
#eval describe []                        -- "empty"
#eval describe ["eggs"]                  -- "only eggs"
#eval describe ["eggs", "bread"]         -- "eggs and bread"
#eval describe ["eggs", "bread", "milk"] -- "eggs and 2 more"
```

## 4. Fill the basket

Your basket holds a limited number of items.
You take items from the front of the list until the basket is full, and leave the rest for the next trip.

Define `splitForBasket`, a function with two parameters: a list and the size of the basket.
It returns a pair: the items in the basket, and the items left on the list.

```lean
#eval splitForBasket ["eggs", "bread", "milk"] 2 -- (["eggs", "bread"], ["milk"])
#eval splitForBasket ["eggs"] 5                  -- (["eggs"], [])
```

## 5. Read out an item

Your phone numbers the items on the list, starting from `1`.
Someone at home asks what item number 2 is.

Define `itemAt`, a function with two parameters: a list and an item number, which is at least `1`.
It returns the item with that number, or `"no such item"` when the list is too short.

```lean
#eval itemAt ["eggs", "bread", "milk"] 2 -- "bread"
#eval itemAt ["eggs"] 3                  -- "no such item"
```
