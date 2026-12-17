# Instructions

The last of the gold rooms ends at a door that opens on raw rock: beyond it, the Builders' works run on into the old mines under the Ember Hills.
Ilva's journal names the places she meant to search down there, and you copy them out as a list of leads.
The list is a `List String`, and the lead to follow first is at its front.

## 1. Add a lead

A new lead is the freshest one, so it goes to the front of the list.
A lead that is already on the list is not added again.

Define `addLead`, a function with two parameters: a lead and a list of leads.
It returns the list with the lead added to the front, or the list unchanged when the lead is already on it.

```lean
#eval addLead "stair" ["shaft", "well"] -- ["stair", "shaft", "well"]
#eval addLead "shaft" ["shaft", "well"] -- ["shaft", "well"]
```

## 2. Take the next lead

Define `nextLead`, a function that takes a list of leads.
It returns the first lead on the list, or `"nothing to follow"` when the list is empty.

```lean
#eval nextLead ["shaft", "well"] -- "shaft"
#eval nextLead []                -- "nothing to follow"
```

## 3. Sum up the list

Every evening, one line in the journal sums up the leads that are still open:

- `"empty"` for an empty list,
- `"only "` followed by the lead, for a list with one lead,
- the two leads joined by `" and "`, for a list with two leads,
- the first lead followed by `" and "`, the number of other leads, and `" more"`, for longer lists.

Define `describe`, a function that takes a list of leads.
It returns the summary of the list.

```lean
#eval describe []                          -- "empty"
#eval describe ["shaft"]                   -- "only shaft"
#eval describe ["shaft", "well"]           -- "shaft and well"
#eval describe ["shaft", "well", "stair"]  -- "shaft and 2 more"
```

## 4. Send a party ahead

Tobin and Sefa go ahead, and take as many leads from the front of the list as two people can follow in a day.
The rest of the list stays with you and Brann.

Define `splitForParty`, a function with two parameters: a list of leads and the number of leads that the advance party takes.
It returns a pair: the leads of the advance party, and the leads left on the list.

```lean
#eval splitForParty ["shaft", "well", "stair"] 2 -- (["shaft", "well"], ["stair"])
#eval splitForParty ["shaft"] 5                  -- (["shaft"], [])
```

## 5. Read out a lead

Sefa numbers the leads on her copy of the list, starting from `1`.
From somewhere down the shaft, she calls for lead number 2.

Define `leadAt`, a function with two parameters: a list of leads and the number of a lead, which is at least `1`.
It returns the lead with that number, or `"no such lead"` when the list is too short.

```lean
#eval leadAt ["shaft", "well", "stair"] 2 -- "well"
#eval leadAt ["shaft"] 3                  -- "no such lead"
```
