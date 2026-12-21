# Instructions

In a niche of the Builders' archive stands a brass drum with a crank, and a strip of bark paper hangs from its slot.
A number shows on the strip, and every turn of the crank prints the next number below it.
Sefa has turned the crank a hundred times, and the strip shows no sign of ending.
Brann opens the casing and laughs: there is no roll of numbers inside, only a wheel with pegs and a wound spring.
The drum keeps the line that shows, and works out the next one when somebody asks for it.

The exercise file already defines the type of such a strip:

```lean
inductive Scroll where
  | blank
  | line (number : Nat) (rest : Thunk Scroll)
  deriving Nonempty
```

`blank` is a strip that has run out.
`line` holds the number that shows, and the rest of the scroll, which waits in a thunk until the crank is turned.

The file also defines two functions for looking at scrolls.
You do not have to change them.

- `Scroll.ofList` takes a list of numbers, and returns a scroll that shows them in order and then runs out.
- `Scroll.first` takes a scroll and a count, and returns the first numbers of the scroll as a list: as many as the count says, or all of them if the scroll runs out before.

## 1. Read what shows

Not every strip in the niche still shows a number.
For a strip that has run out, Sefa can work the number out from the Builders' tables, which costs her an hour, so she only does it when she must.

Define `showing`, a function that takes a scroll, and a thunk with the number that Sefa would work out.
It returns the number that shows on the scroll.
For a blank scroll, it returns Sefa's number.
The thunk must not be forced when the scroll shows a number.

```lean
#eval showing (Scroll.ofList [7, 9, 4]) (Thunk.mk fun _ => 60) -- 7
#eval showing Scroll.blank (Thunk.mk fun _ => 60)              -- 60
```

## 2. Turn the crank

Define `lineAfter`, a function that takes a number of turns of the crank and a scroll.
It returns the number that shows after that many turns.
If the scroll runs out before, it returns `none`.

```lean
#eval lineAfter 0 (Scroll.ofList [7, 9, 4]) -- some 7
#eval lineAfter 2 (Scroll.ofList [7, 9, 4]) -- some 4
#eval lineAfter 3 (Scroll.ofList [7, 9, 4]) -- none
```

## 3. Set the pegs

Each peg of the wheel carries a number.
The drum prints the numbers of its pegs in order, and when the wheel has gone round, it prints them again, without end.

Define `pegged`, a function that takes the numbers of the pegs, as a list.
It returns the scroll that repeats these numbers for ever.
A wheel without pegs prints nothing, so its scroll is blank.
The exercise file marks this function `partial`, because a scroll without an end is built by a recursion without an end.

```lean
#eval (pegged [3, 1, 2]).first 7        -- [3, 1, 2, 3, 1, 2, 3]
#eval (pegged []).first 4               -- []
#eval lineAfter 1000 (pegged [3, 1, 2]) -- some 1
```

## 4. Couple two drums

A second drum stands in the next niche.
Brann couples the two with a chain, so that one turn of the crank moves both, and a single strip shows the sum of their two numbers.

Define `summed`, a function that takes two scrolls.
It returns the scroll whose first line is the sum of their first lines, whose second line is the sum of their second lines, and so on.
The new scroll runs out as soon as one of the two does.
The function has to return for scrolls that never end, too.

```lean
#eval (summed (Scroll.ofList [1, 2, 3]) (Scroll.ofList [10, 20])).first 5 -- [11, 22]
#eval (summed (pegged [1, 2]) (pegged [10, 20, 30])).first 4              -- [11, 22, 31, 12]
```

## 5. Wait for a large number

Sefa is sure that the Builders hid something behind the large numbers, and wants to know how long she has to turn for one.

Define `cranksUntil`, a function that takes a limit and a scroll.
It returns how many turns of the crank it takes until a number greater than the limit shows.
That is `0` turns when the number that shows at the start is already greater.
If the scroll runs out before such a number shows, it returns `none`.

```lean
#eval cranksUntil 25 (Scroll.ofList [7, 30, 4]) -- some 1
#eval cranksUntil 5 (Scroll.ofList [7, 30, 4])  -- some 0
#eval cranksUntil 99 (Scroll.ofList [7, 30])    -- none
#eval cranksUntil 2 (pegged [1, 2, 3])          -- some 2
```

On a scroll that never ends and never shows such a number, Sefa would turn for ever, and so would the function: the tests do not ask for that.
