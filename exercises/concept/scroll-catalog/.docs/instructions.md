# Instructions

Sefa has waited half her life for this room: shelf after shelf of the Builders' scrolls, most of them copied more than once over the centuries.
She will not leave before there is a catalog, and you are the one who writes it.
Each scroll has a title, the scribe who copied it, and the year of the copy:

```lean
structure Scroll where
  title : String
  scribe : String
  year : Nat
```

The examples below use these scrolls:

```lean
def deeps : Scroll := { title := "Deeps", scribe := "Fenn the Younger", year := 1965 }
def laterDeeps : Scroll := { title := "Deeps", scribe := "Fenn the Younger", year := 2021 }
def loudDeeps : Scroll := { title := "DEEPS", scribe := "fenn the younger", year := 2021 }
def embers : Scroll := { title := "Embers", scribe := "Juna of the Wend", year := 1815 }
```

## 1. Make scrolls comparable

Add a `deriving` clause to `Scroll`, so that the tests can show scrolls, and so that scrolls can be compared with `==`, hashed, and compared with `compare`.
Scrolls are ordered by title, then by scribe, then by year.

```lean
#eval compare deeps embers -- Ordering.lt
#eval deeps == laterDeeps  -- false
```

## 2. Show a scroll

Complete the instance of `ToString` for `Scroll` in the exercise file.
A scroll is shown as its title, `" by "`, its scribe, and its year between parentheses.

```lean
#eval toString deeps      -- "Deeps by Fenn the Younger (1965)"
#eval s!"Found: {embers}" -- "Found: Embers by Juna of the Wend (1815)"
```

## 3. Write the catalog

Define `catalog`, a function that takes a list of scrolls.
It returns the scrolls shown as in task 2, in the order of task 1.

```lean
#eval catalog [embers, deeps] -- ["Deeps by Fenn the Younger (1965)", "Embers by Juna of the Wend (1815)"]
#eval catalog []              -- []
```

## 4. Spot the same text

The scribes never agreed on capital letters, and a later copy of a text is still the same text.

Define `sameScroll`, a function that takes two scrolls.
It returns whether the scrolls have the same title and the same scribe, ignoring upper and lower case.
The year does not matter.

```lean
#eval sameScroll deeps loudDeeps -- true
#eval sameScroll deeps embers    -- false
```

## 5. Find the most copied scroll

A shelf may hold several identical copies of a scroll: equal with `==`, so with the same title, scribe and year.

Define `mostCopies`, a function that takes a list of scrolls.
It returns the scroll with the most copies in the list, or `none` if the list is empty.
When several scrolls have the same, highest number of copies, it returns the first of them in the order of task 1.

```lean
#eval (mostCopies [embers, deeps, embers]).map toString -- some "Embers by Juna of the Wend (1815)"
#eval mostCopies []                                     -- none
```
