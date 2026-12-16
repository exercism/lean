# Lean track syllabus plan

This is the plan for the Lean track's concept exercises (the syllabus).
It lists every concept in the order it unlocks, and gives each one a short design brief.
It builds on the three concepts already drafted in `reference/` (`basics`, `numbers`, `booleans`).

All Lean facts below were checked against the track's toolchain, Lean v4.36.0, with the `Lean` library removed (as the test runner does), and against the [Lean Language Reference][ref].

## Goals

- Teach Lean as a **general-purpose programming language**: types, functions, data modeling, collections, errors, effects.
- Cover proofs and dependent types in a few dedicated concepts, lightly, as a feature that improves the code: a theorem about a function is a test that covers every input and cannot be skipped, and a type can carry a fact so that the code never checks it again.
- Write for high school or college students who know some programming (for example Python or JavaScript), but not necessarily functional programming.
- Keep text short and simple, in the tone of the Elm, Julia, Tcl, Factor and x86-64 Assembly tracks.
- Pair every concept with exactly one concept exercise, with an original story.

## Track-wide rules

These follow from the toolchain and the test runner, and apply to every exercise.

- The toolchain is `leanprover/lean4:v4.36.0`, built with `-DwarningAsError=true`.
  Any warning fails the build: deprecated functions, unused variables, and leftover `sorry`.
- Every parameter of an exemplar function must be used, or the unused-variables linter fails the build.
  Design function signatures so that every argument matters.
- `import Lean` is impossible (the runner deletes the `Lean` library).
  `import Std` and its modules work.
- Expected values in tests must be objectively checkable with `BEq` and `Repr`, which `LeanTest.assertEqual` needs.
  Custom types in tests need `deriving Repr, BEq`, so stubs include that line.
- `Float` results are compared exactly, so test values must be exactly representable (like `2.5` or `0.25`), or the task asks for a rounded result.
- `HashMap.toList` has no fixed order, so tests never depend on it.
- IO is testable: a test can capture standard output with `IO.FS.withIsolatedStreams`, and fake standard input with `IO.withStdin` and `IO.FS.Stream.ofBuffer`.
- Proof exercises are checked by compiling: the test restates each theorem's statement and refers to the student's proof, so the statement cannot be weakened.
  The tests also check the given definitions on a few values, so that changing a definition does not make a theorem easy.
  A student who wants to cheat still can (with `set_option warn.sorry false`, or an `axiom`); Exercism does not try to stop that.
- Stubs follow the style of the track's practice exercises: each body is `sorry --remove this line and implement the function` (or `the proof`), with a `/-- … -/` doc comment above the declaration.
  The test runner builds with `lake --wfail`, so a `sorry` anywhere stops the whole test file from compiling: a student sees test results only once every task is done.
  "Per-task test results" under "Planned work" describes the options.

## The syllabus at a glance

| # | Concept | Exercise | Prerequisites | Status |
|---|---|---|---|---|
| | **1. Foundations** | | | |
| 1 | `basics` | `cartographers-ledger` | — | drafted |
| 2 | `numbers` | `mountain-hike` | `basics` | drafted |
| 3 | `booleans` | `two-witnesses` | `basics` | drafted |
| 4 | `conditionals` | `ferry-toll` | `booleans`, `numbers` | written |
| 5 | `chars` | `cipher-wheel` | `conditionals` | written |
| 6 | `strings` | `travel-papers` | `chars` | written |
| 7 | `local-definitions` | `expedition-rations` | `conditionals` | written |
| 8 | `floats` | `steam-launch` | `local-definitions` | written |
| | **2. Functions** | | | |
| 9 | `function-arguments` | `sleeping-griffin` | `local-definitions` | written |
| 10 | `higher-order-functions` | `potion-brewer` | `local-definitions` | written |
| 11 | `function-composition` | `lens-grinder` | `higher-order-functions` | written |
| | **3. Modeling data** | | | |
| 12 | `pattern-matching` | `brass-peddler` | `strings`, `local-definitions` | written |
| 13 | `tuples` | `star-chart` | `pattern-matching` | written |
| 14 | `enumerations` | `tide-gate` | `pattern-matching` | written |
| 15 | `structures` | `expedition-roster` | `tuples`, `enumerations` | written |
| 16 | `inductive-types` | `ruin-chambers` | `structures` | written |
| 17 | `namespaces` | `clockwork-scout` | `inductive-types`, `function-composition` | written |
| 18 | `option` | `dungeon-delver` | `inductive-types`, `higher-order-functions` | written |
| | **4. Lists, recursion and loops** | | | |
| 19 | `lists` | `clue-list` | `option` | written |
| 20 | `recursion` | `mine-carts` | `lists` | written |
| 21 | `tail-recursion` | `long-march` | `recursion` | written |
| 22 | `termination` | `bottomless-stair` | `recursion` | written |
| 23 | `list-functions` | `quartermaster` | `lists`, `function-composition` | written |
| 24 | `loops` | `deep-dig` | `lists` | written |
| | **5. Collections** | | | |
| 25 | `arrays` | `crystal-niches` | `loops`, `list-functions` | written |
| 26 | `string-processing` | `captains-log` | `list-functions`, `loops` | written |
| 27 | `hash-maps` | `riddle-duels` | `arrays`, `namespaces` | written |
| 28 | `ordering` | `race-to-the-gate` | `arrays` | written |
| | **6. Types and abstraction** | | | |
| 29 | `generics` | `sealed-chests` | `namespaces`, `list-functions` | written |
| 30 | `recursive-types` | `forking-tunnels` | `generics`, `recursion` | written |
| 31 | `type-classes` | `relic-keeper` | `generics` | written |
| 32 | `deriving` | `scroll-catalog` | `type-classes`, `hash-maps`, `ordering` | written |
| 33 | `operator-overloading` | `dead-reckoning` | `type-classes` | written |
| 34 | `coercions` | `foreign-coins` | `operator-overloading` | written |
| | **7. Errors and effects** | | | |
| 35 | `except` | `counting-house` | `generics` | written |
| 36 | `do-notation` | `archive-pass` | `except`, `string-processing` | written |
| 37 | `io` | `riddle-guardian` | `do-notation` | written |
| 38 | `io-errors` | `vault-door` | `io` | written |
| 39 | `monads` | `expedition-journal` | `type-classes`, `io` | written |
| 40 | `state` | `relic-tags` | `monads` | written |
| 41 | `monad-transformers` | `golem-workshop` | `state`, `io-errors` | written |
| | **8. Working with bits** | | | |
| 42 | `fixed-width-integers` | `brass-reckoner` | `tuples` | written |
| 43 | `bitwise-operations` | `prism-lock` | `fixed-width-integers` | written |
| | **9. Proofs and dependent types** | | | |
| 44 | `propositions` | `arbiters-door` | `recursion` | written |
| 45 | `tactics` | `night-watch` | `propositions`, `generics` | written |
| 46 | `dependent-types` | `seven-lanterns` | `arrays`, `propositions` | written |
| 47 | `subtypes` | `guardians-scale` | `dependent-types` | written |
| | **10. Extending the language** | | | |
| 48 | `notation` | `builders-numerals` | `operator-overloading` | written |
| 49 | `macros` | `spell-book` | `notation`, `loops` | written |

The table is in teaching order, and every concept comes after its prerequisites.
`bin/sort-concepts`, which the track's CI runs with `--check`, sorts `config.json` wave by wave instead, so the promoted `config.json` lists the concepts in a different order that is also valid.
`reference/config.json.additions` is already in that order.
No prerequisite in the table is implied by another one, so the syllabus graph has no redundant edges.
Section 8 unlocks early in the tree, but is listed late because few other concepts build on it.
No exercise slug collides with this track's practice exercises, or with the concept exercises of the reference tracks.

## How to read a brief

Each brief has the same parts.

- **Teaches**: what the concept's `introduction.md` covers, and what the exercise tests.
- **Exercise**: the story, and its tasks, as written in the exercise.
- **Left to later concepts**: related ideas this concept does not cover, and the concept that does.
- **Not covered**: related ideas the syllabus deliberately leaves out, and why.
- **Lean 4.36 notes**: pitfalls checked against the toolchain, where there are any.

---

## 1. Foundations

### 1. `basics` — Basics (drafted)

- **Teaches:** `def` for values and functions, explicit parameter and return types, grouping parameters of the same type (`(a b : Nat)`), calling functions with space-separated arguments, `#eval` for exploring, line and block comments, the `namespace` wrapper of every exercise file.
- **Exercise:** `cartographers-ledger`. Ilva Quill is missing, and the student works out from her ledger what the strongbox should hold.
- **Left to later concepts:** `Nat` and `Int` details → `numbers`. Local names → `local-definitions`. Default and named arguments → `function-arguments`. Namespaces beyond the wrapper → `namespaces`. `#check` → `coercions` and `propositions`, which each explain it in one sentence where they first use it.
- **Not covered:** type inference details (the track always writes types), `#print`.
- **Lean 4.36 notes:** the drafted exemplar compiles as written.
  Tests should not have expenses above takings, which would expose `Nat` subtraction before `numbers` teaches it.

### 2. `numbers` — Numbers (drafted)

- **Teaches:** `Nat` and `Int`, unbounded size, `+ - * / %`, truncated `Nat` subtraction, negative literals and their parentheses, Euclidean `Int` division and remainder, `Int.natAbs`.
- **Exercise:** `mountain-hike`. The student walks the hill road out of Saltmere and checks Ilva's notes against their own log.
- **Left to later concepts:** comparison operators are shown but only used from `conditionals`. Converting between `Nat` and `Int` → `coercions`. `Float` → `floats`. Fixed-size integers → `fixed-width-integers`.
- **Not covered:** `Int.tdiv`, `Int.fdiv` and other division conventions, `Nat.pow` details, `Nat.gcd` and friends (practice exercises can introduce them).
- **Lean 4.36 notes:** verified: `(-7 : Int) / 3 = -3`, `(-7 : Int) % 3 = 2`, `7 / (-3 : Int) = -2`, `7 % (-3 : Int) = 1`, `(8 : Nat) - 20 = 0`.

### 3. `booleans` — Booleans (drafted)

- **Teaches:** `Bool`, `true`, `false`, `&&`, `||`, `!`, `^^`, short-circuit evaluation, `==` and `!=` on `Bool`.
- **Exercise:** `two-witnesses`. Two people saw Ilva leave, and the student decides what their accounts are worth.
- **Left to later concepts:** `if` expressions and comparisons → `conditionals`. `Prop` versus `Bool` → `propositions`.
- **Not covered:** `Bool` functions such as `Bool.toNat`, `xor` as a function name.

### 4. `conditionals` — Conditionals

- **Teaches:** comparison operators `< <= > >= == !=` on numbers, `if … then … else …` as an expression with a value, both branches having the same type, `else if` chains, combining conditions with `&&` and `||`.
  The text calls the part after `if` a "condition", without claiming it must be a `Bool`.
- **Exercise:** `ferry-toll`. The ferry across the Wend charges by the hour, with a night surcharge and a cap.
  1. `isLongCrossing hours`: find long stays.
  2. `hourlyRate hours`: find the hourly rate.
  3. `toll hours atNight`: calculate the toll.
  4. `cappedToll hours atNight`: cap the toll.
- **Left to later concepts:** `if let` → `option`. `match` → `pattern-matching`. `if h : …` → `dependent-types`. Why conditions can be propositions → `propositions`. `max` and `min` → `ordering`.
- **Not covered:** `decide`, `Decidable` (named only in `propositions`).

### 5. `chars` — Characters

- **Teaches:** `Char` and literals like `'a'`, `'\n'`, comparing characters, `isAlpha`, `isDigit`, `isUpper`, `isLower`, `isAlphanum`, `isWhitespace`, `toUpper`, `toLower`, `toNat`, `Char.ofNat`.
- **Exercise:** `cipher-wheel`. The student rebuilds the cipher wheel that Ilva's journal is written with.
  1. `alphabetIndex letter`: find a letter's position.
  2. `letterAt position`: find the letter at a position.
  3. `shiftLetter letter steps`: shift a letter.
  4. `encode char steps`: encode any character.
- **Left to later concepts:** strings → `strings`. Iterating over a string's characters → `string-processing`.
- **Not covered:** Unicode details beyond "a `Char` is a Unicode character", `UInt32` representation, `Char.isValidChar`.
- **Lean 4.36 notes:** `Char.ofNat` returns `'\0'` for invalid code points, so tasks only produce letters.

### 6. `strings` — Strings

- **Teaches:** string literals and escapes, `++` (and `append`), `length`, `isEmpty`, `==` and `<` on strings, `toUpper`, `toLower`, `capitalize`, `startsWith`, `endsWith`, `contains` (with a `Char`), `push`, `toString` on numbers, string interpolation `s!"…{e}…"`.
- **Exercise:** `travel-papers`. The clerk at the pass gate seals travel papers: a number, a name and a trade.
  1. `displayName first last`: format the name.
  2. `tradeLabel trade`: format the trade.
  3. `passLine first last trade number`: print the badge line.
  4. `fitsOnSeal first last trade number`: check the length.
- **Left to later concepts:** splitting, trimming, character iteration, `toList`, parsing numbers → `string-processing`.
- **Not covered:** `String.Pos` and byte positions, raw string literals, `Substring`.
- **Lean 4.36 notes:** `String.get?`, `String.get` and `String.iter` are deprecated (build failure), and `String.trim`, `String.reverse` no longer exist.
  `drop`, `take`, and `trimAscii` return a `String.Slice`, so they wait until `string-processing`.

### 7. `local-definitions` — Local Definitions

- **Teaches:** `let x := e` (optionally with a type) to name intermediate values, several `let`s on their own lines, shadowing, helper functions defined after the body with `where`, the difference between a top-level `def` and a local name.
- **Exercise:** `expedition-rations`. Rations for the road inland come in crates of 8: how many to buy, what is left over, and what each traveler pays.
  1. `cratesToBuy travelers rationsEach`: order enough pizza.
  2. `spareRations travelers rationsEach`: count the leftovers.
  3. `supplyCost travelers rationsEach`: calculate the cost.
  4. `costPerTraveler travelers rationsEach`: share the cost.
- **Left to later concepts:** `let mut` → `loops`. Destructuring `let (a, b) := …` → `tuples`. Recursive helpers in `where` → `tail-recursion`.
- **Not covered:** `let rec` (the track uses `where`), `have` (only in `tactics`).

### 8. `floats` — Floating-Point Numbers

- **Teaches:** `Float` literals (`2.5`, `1e3`), arithmetic, `/` as true division, `Nat.toFloat` and `Int.toFloat`, `floor`, `ceil`, `round`, `sqrt`, converting back with `toUInt64` and `toNat`, why `0.1 + 0.2 == 0.3` is `false`.
- **Exercise:** `steam-launch`. The steam launch Heron goes upriver: the coal it needs, its cost, the hours under way and the stops to take on coal.
  1. `coalNeeded km sacksPer100Km`: calculate the fuel needed.
  2. `coalCost km sacksPer100Km pricePerSack`: calculate the fuel cost.
  3. `travelHours km speed`: calculate the driving time.
  4. `coalingStops km bunkerSacks sacksPer100Km`: count the refueling stops.
- **Left to later concepts:** `UInt64` as a type → `fixed-width-integers`.
- **Not covered:** `Float32`, NaN and infinity, formatting with a chosen number of decimals, `OfScientific`.
- **Lean 4.36 notes:** `Float` prints with six decimals (`2.500000`).
  Test values must be exactly representable.

## 2. Functions

### 9. `function-arguments` — Default and Named Arguments

- **Teaches:** default values for parameters (`(shots : Nat := 1)`), leaving out defaulted arguments, passing arguments by name (`(shots := 2)`), named arguments in any order.
- **Exercise:** `sleeping-griffin`. At the Sleeping Griffin, the inn at the crossroads, everyone orders "the usual", and the student prices the suppers.
  1. `mealPrice ladles bread`: price a drink.
  2. `tablePrice meals ladles bread`: price an order.
  3. `withDiscount price percent`: apply a discount.
  4. `crewSupper crew`: price the office order.
- **Left to later concepts:** implicit arguments `{α : Type}` → `generics`. Instance arguments `[…]` → `type-classes`.
- **Not covered:** `optParam` and `autoParam` by name.

### 10. `higher-order-functions` — Higher-Order Functions

- **Teaches:** function types (`Nat → Nat`), `fun x => e`, the `·` shorthand (`(· + 1)`), passing functions as arguments, returning functions, currying (every function takes one argument at a time), partial application.
- **Exercise:** `potion-brewer`. Tobin's price for guiding the expedition is a marsh-fever remedy, and each ingredient is a function on the potion's potency.
  1. `applyTwice effect potency`: add an ingredient twice.
  2. `boost amount`: make a booster.
  3. `brew first second potency`: brew with two ingredients.
  4. `stabilize limit effect potency`: stabilize a potion.
- **Left to later concepts:** `|>` and `∘` → `function-composition`. Functions over any type → `generics`. Functions on lists → `list-functions`.
- **Not covered:** `Function.const`, `flip`, `id` by name (`generics` mentions `id`).

### 11. `function-composition` — Pipelines and Composition

- **Teaches:** `x |> f`, `f <| x`, `f ∘ g`, reading long pipelines top to bottom, why `<|` avoids parentheses.
- **Exercise:** `lens-grinder`. Brann grinds the lens that shows Ilva's hidden ink, and each step at his bench is a function on the glass's clarity.
  1. `polishAndTint`: combine two stations.
  2. `fullBench blank`: run the full line.
  3. `customBench extra`: add a special station.
  4. `showsInk blank`: inspect the parts.
- **Left to later concepts:** `|>.method` → `list-functions` (for list functions in pipelines) and `namespaces` (for your own functions).
- **Not covered:** `>>=` (`monads`), point-free style as a goal in itself.

## 3. Modeling data

### 12. `pattern-matching` — Pattern Matching

- **Teaches:** `match e with | p => …`, literal patterns on `Nat`, `Int`, `Char`, `String` and `Bool`, wildcard `_`, variable patterns, alternatives (`| 1 | 2 => …`), `n + 1` patterns, matching several values at once (`match a, b with`), defining functions by equations (`def f : Nat → String | 0 => … | n + 1 => …`), exhaustiveness and the error for a missing case.
- **Exercise:** `brass-peddler`. A coin-fed brass automaton at the gate of the Hollow Observatory still sells supplies, and Sefa shows the student how it works.
  1. `wareName code`: name the snack.
  2. `shelfOf lever`: read the keypad.
  3. `price shelf hasToken`: find the price.
  4. `changeMessage change`: report the change.
- **Left to later concepts:** tuple patterns → `tuples`. Constructor patterns → `enumerations` and `inductive-types`. List patterns → `lists`.
- **Not covered:** guards on match arms, because **Lean 4 has no match guards** (use `if` inside the arm). As-patterns (`n@…`), inaccessible patterns, `match h : e with`.

### 13. `tuples` — Tuples

- **Teaches:** pairs `(a, b)` and their type `α × β`, `.1`, `.2`, `.fst`, `.snd`, triples as nested pairs, destructuring with `let (x, y) := p`, tuple patterns in `match`, returning several values.
- **Exercise:** `star-chart`. The first hall of the observatory has a star chart for a ceiling, and Ilva left a chalk mark on its floor grid.
  1. `moveBy point dx dy`: move a point.
  2. `distanceSquared a b`: measure the distance.
  3. `axisName point`: find the axis.
  4. `closerStar here a b`: find the closer star.
- **Left to later concepts:** named fields → `structures`. `Prod` as a generic type → `generics`.
- **Not covered:** `Sum` (the track models alternatives with `inductive-types`), `Prod.map`.

### 14. `enumerations` — Enumerations

- **Teaches:** `inductive T where | a | b | c`, constructors with qualified names (`Light.red`) and the `.red` shorthand when the type is known, matching on enumerations, exhaustiveness, `deriving Repr, BEq` as a recipe to print and compare values.
- **Exercise:** `tide-gate`. The tide floods the passage under the observatory, and the lantern of its gate shows red, amber or green.
  1. `Lantern`: define the colors.
  2. `next lantern`: change the lantern.
  3. `canPass lantern hasToken`: decide who can go.
  4. `duration lantern isStorm`: time each color.
  5. `cycleTime isStorm`: time a full cycle.
- **Left to later concepts:** constructors with data → `inductive-types`. What `deriving` does → `deriving`. `open` → `namespaces`.
- **Not covered:** `Fin`-based encodings, `toCtorIdx`.

### 15. `structures` — Structures

- **Teaches:** `structure` with named fields, building values with `{ x := 1, y := 2 }`, `Point.mk`, the anonymous constructor `⟨1, 2⟩`, field access `p.x`, functional update `{ p with x := 3 }`, default field values, `deriving Repr, BEq`, matching on structures.
- **Exercise:** `expedition-roster`. The expedition now has a crew, and the student keeps its roster: rank, stamina and coins.
  1. `Member`: define the member sheet.
  2. `enlist name`: create a new member.
  3. `tire member amount`: take damage.
  4. `promote member`: rank up.
  5. `buyTonic member`: buy a potion.
- **Left to later concepts:** functions in the structure's namespace and dot calls like `c.levelUp` → `namespaces`. Type parameters → `generics`. Comparing and sorting → `ordering`.
- **Not covered:** inheritance with `extends`, structure eta, `@[ext]`.

### 16. `inductive-types` — Inductive Types

- **Teaches:** constructors that carry values (`| square (side : Nat)`), several fields per constructor, building values, extracting data by matching, modeling "one of several shapes" (sum types), combining structures and inductives.
- **Exercise:** `ruin-chambers`. The student draws the floor plan of the outer ruins: rectangular halls, square cells and L-shaped galleries.
  1. `Chamber`: define the plots.
  2. `area chamber`: calculate the area.
  3. `wallLength chamber`: calculate the fence length.
  4. `rescale chamber factor`: rescale a chamber.
  5. `largerChamber a b`: pick the larger chamber.
- **Left to later concepts:** types that contain themselves → `recursive-types`. Type parameters → `generics`.
- **Not covered:** indexed families, mutual inductive types, structural eta.

### 17. `namespaces` — Namespaces and Dot Notation

- **Teaches:** `namespace X … end X`, qualified names, `open X` and `open X in`, defining `def Robot.charge` to put a function in a type's namespace, calling it with dot notation (`r.charge`), `|>.charge` in pipelines, `private def`.
- **Exercise:** `clockwork-scout`. Brann's wind-up scout walks the passages that are too narrow for a person, on a spring that runs down.
  1. `Scout.wind scout`: wind the spring.
  2. `Direction.opposite direction`: turn around.
  3. `Scout.move scout direction`: move.
  4. `Scout.circlePillar scout`: clean a square.
- **Left to later concepts:** `Std` namespaces → `hash-maps`.
- **Not covered:** `section` and `variable`, `export`, `protected`, `_root_`.

### 18. `option` — Option

- **Teaches:** `Option α` as "maybe a value", `some x` and `none`, matching on options, `if let some x := o then … else …`, `getD`, `isSome`, `isNone`, `map`, `bind`, `<|>` (first value that is present).
- **Exercise:** `dungeon-delver`. The scout's map shows numbered rooms under the star hall; some hold Builders' gold, and some doors will not open.
  1. `treasureIn room`: find the treasure.
  2. `mapNote room`: write the map note, by matching on an option.
  3. `goldOrZero room`: count the gold.
  4. `withCharm room`: use a lucky charm.
  5. `treasureBehind door`: open a door.
  6. `firstTreasure a b`: search two rooms.
- **Left to later concepts:** `Option` as a generic type → `generics`. Chaining with `do` → `do-notation`. Errors with a reason → `except`.
- **Not covered:** `get!` (panics, avoid), `Option.get` with a proof, `Option` as `Alternative`.

## 4. Lists, recursion and loops

### 19. `lists` — Lists

- **Teaches:** `[1, 2, 3]` and `List Nat`, `[]`, `::`, `++`, `length`, `isEmpty`, `head?`, `getLast?`, `xs[i]?`, `idxOf?`, `reverse`, `take`, `drop`, `contains`, `sum`, list patterns (`[]`, `[x]`, `x :: rest`).
- **Exercise:** `clue-list`. At the mouth of the mines under the Ember Hills, the crew keeps a list of the places that Ilva's journal names, and follows them in order.
  1. `addLead lead leads`: add an lead.
  2. `nextLead leads`: find the next lead.
  3. `describe leads`: describe the leads.
  4. `splitForParty leads partySize`: fill the basket.
  5. `leadAt leads number`: read out an lead, with `xs[i]?`.
- **Left to later concepts:** writing recursive list functions → `recursion`. `map`, `filter`, folds → `list-functions`. Sorting → `ordering`.
- **Not covered:** `List.get` with a proof, `List.iota` and `List.enum` (removed), lazy lists.

### 20. `recursion` — Recursion

- **Teaches:** functions that call themselves, base cases, recursion on `Nat` with `n + 1` patterns and on lists with `x :: xs`, how Lean accepts a recursive function when an argument gets structurally smaller.
- **Exercise:** `mine-carts`. The Builders' mine railway still runs, and before the crew rides a train of ore carts into the hill, the student counts it, weighs it and looks for blasting powder.
  1. `cartCount train`: count the wagons.
  2. `totalWeight train`: weigh the train.
  3. `hasHazard train`: check for dangerous cargo.
  4. `heaviest train`: find the heaviest cart.
  5. `addCarts count cart train`: add wagons.
- **Left to later concepts:** accumulators → `tail-recursion`. When Lean cannot see the recursion ends → `termination`. Recursion over trees → `recursive-types`.
- **Not covered:** `mutual` blocks, `Nat.rec` and recursors.

### 21. `tail-recursion` — Tail Recursion

- **Teaches:** threading an accumulator, a helper `go` defined with `where`, why compiled tail calls do not grow the stack, reversing as a side effect of accumulating.
- **Exercise:** `long-march`. The tunnels under the Ember Hills take days to cross, and Tobin counts the paces walked each day on a brass tally.
  1. `totalPaces days`: count all steps.
  2. `bestDay days`: find the best day.
  3. `daysToGoal days goal`: reach a goal.
  4. `longestStreak days goal`: find the longest streak.
- **Left to later concepts:** loops with `let mut` → `loops`. Folds → `list-functions`.
- **Not covered:** how the compiler implements tail calls, `@[specialize]`.

### 22. `termination` — Termination

- **Teaches:** why Lean requires every function to finish, that Lean often proves this itself (for example recursion on `n / 10`), reading a "failed to prove termination" error, `termination_by` to name the decreasing measure, `decreasing_by` with a hint, `partial def` as an escape hatch and what it costs (no reasoning about the function, the return type must be inhabited).
- **Exercise:** `bottomless-stair`. A number gate asks three riddles before it opens onto a stair of numbered landings, which nobody has proved to reach the floor from every landing.
  1. `digitSum n`: add the digits.
  2. `toBinary n`: write a number in binary.
  3. `gcd a b`: find the greatest common divisor.
  4. `highestLanding n`: find the highest point of a Collatz sequence, which needs `partial`.
- **Left to later concepts:** what a proof is → `propositions`. `omega` → `tactics`.
- **Not covered:** well-founded relations, lexicographic measures, `WellFounded.fix`, `unsafe`, `implemented_by`.
- **Lean 4.36 notes:** verified: `n / 10` recursion and a `hi - lo` binary search are accepted with no annotation.
  `gcd` on `a % b` fails without help.
  The introduction, the hint and the exemplar all use `decreasing_by exact Nat.mod_lt _ (by omega)`, with no named hypothesis: a hypothesis used only inside `decreasing_by` triggers the unused-variable warning.
  The introduction explains `exact`, `_` and `by omega` in one sentence each, and the hint points to that example, so task 3 reuses it.
  `partial` fails on a type without an `Inhabited` or `Nonempty` instance.

### 23. `list-functions` — List Functions

- **Teaches:** `map`, `filter`, `foldl`, `foldr`, `any`, `all`, `find?`, `filterMap`, `zip`, `zipWith`, `partition`, chaining them with `|>` and `|>.map`.
- **Exercise:** `quartermaster`. After a week below ground, the student takes stock of the supplies: what was used, what ran out, and what to send for.
  1. `costs supplies`: find what each product earned.
  2. `ranOut supplies`: find what used out.
  3. `totalCost supplies`: count the day's totalCost.
  4. `firstUnused supplies`: find a product nobody bought.
  5. `restockList supplies minimum`: write the restock list.
- **Left to later concepts:** `mergeSort` → `ordering`. Functions on any element type → `generics`. `mapM` → `do-notation`.
- **Not covered:** `List.enum` (removed, use `zipIdx`), `List.bind`/`flatMap`, laziness.

### 24. `loops` — Loops

- **Teaches:** imperative-style code in pure functions with `Id.run do`, `let mut` and reassignment with `:=`, `for x in xs do`, ranges `0...n` and `1...=n`, `while`, `break`, `continue`, early `return`, `if` without `else` inside `do`.
  The text stresses that values are still immutable: `let mut` only rebinds a local name.
- **Exercise:** `deep-dig`. A rockfall blocks the passage, and the crew digs through it: the student reads the dig log, plans the shifts, and works out when Brann's winch can lift the last slab.
  1. `firstWeekDug log`: add up your first week.
  2. `daysToLift start increase goal`: count the shifts to your goal.
  3. `firstGoodDay log threshold`: find your first long run.
  4. `digPlan start shifts`: plan your shifts.
- **Left to later concepts:** `do` with `Option`, `Except` and `IO` → `do-notation` and `io`. What `Id` is → `monads`.
- **Not covered:** `repeat`, nested-action rules in detail, `ForIn` instances for custom types.
- **Lean 4.36 notes:** `0...5`, `1...=5`, and `[0:5]` all work in `for`.
  The reference manual documents the `...` family, so the track uses it.

## 5. Collections

### 25. `arrays` — Arrays

- **Teaches:** `#[1, 2, 3]` and `Array Nat`, `size`, `xs[i]?`, `xs[i]!` (and that it panics), `push`, `pop`, `set!`, `modify`, `map`, `foldl`, `toList`, `List.toArray`, looping over arrays, when to prefer `Array` (fast indexing, in-place updates when not shared) over `List`.
- **Exercise:** `crystal-niches`. Behind the rockfall, a gallery is lit by crystals that stand in a row of niches, and the student keeps track of which niches are full.
  1. `nicheAt row i`: look up a seat.
  2. `fill row i`: fill a seat.
  3. `emptyNiches row`: count the free seats.
  4. `bestEmptyNiche row`: find the best seat.
- **Left to later concepts:** indexing with a proof (`xs[i]` with `h : i < xs.size`) → `dependent-types`. Sorting → `ordering`. `Vector` → `dependent-types`.
- **Not covered:** `Array.get?` (gone), `Subarray`, `ByteArray`, `FloatArray`, performance internals.
- **Lean 4.36 notes:** `Array.set` needs a proof, so the track uses `set!` until `dependent-types`.

### 26. `string-processing` — String Processing

- **Teaches:** `for c in s do`, `toList` and `String.ofList`, `any`, `all`, `map`, `foldl` on strings, `splitOn`, `intercalate`, `String.join`, `replace`, `toNat?` and `toInt?`, slices: `trimAscii`, `drop` and `take` return a `String.Slice`, and `.copy` turns it back into a `String`.
- **Exercise:** `captains-log`. Past the gallery lies the abandoned camp of the Gilded Compass, and in it Captain Varro's log, written in a hurried and messy hand.
  1. `kind entry`: read the kind.
  2. `note entry`: read the note.
  3. `amount entry`: read the error code.
  4. `reformat entry`: rewrite the entry.
  5. `hideNumbers entry`: hide the numbers.
- **Left to later concepts:** reading lines from input → `io`.
- **Not covered:** `String.Pos`, `String.split` with iterators (mentioned only), regular expressions, Unicode normalization.
- **Lean 4.36 notes:** `String.mk` is deprecated, use `String.ofList`.
  `String.split` returns an iterator of slices, so the exercise uses `splitOn`.

### 27. `hash-maps` — Hash Maps

- **Teaches:** `import Std.Data.HashMap`, `Std.HashMap String Nat`, the empty map `{}`, `insert`, `m[k]?`, `getD`, `contains`, `erase`, `alter`, `modify`, `fold`, `toList`, `ofList`, `size`, and `Std.HashSet` briefly.
- **Exercise:** `riddle-duels`. Varro's crew returns to its camp, and since the guild forbids blades below ground, the two crews settle their dispute with riddle duels, of which the student keeps the tally.
  1. `addDuelist tally name`: add a team.
  2. `tallyLine tally name`: show a team's score.
  3. `recordDuel tally challenger defender challengerRiddles defenderRiddles`: record a match.
  4. `totalPoints tally`: count all points.
- **Left to later concepts:** using your own type as a key (`Hashable`) → `deriving`.
- **Not covered:** `Std.TreeMap` and `Std.DHashMap`, hashing internals, iteration order (unspecified).
- **Lean 4.36 notes:** there is no `HashMap.empty`; use `{}`, `∅` or `ofList`.

### 28. `ordering` — Ordering

- **Teaches:** `compare` and the `Ordering` type (`.lt`, `.eq`, `.gt`), `max` and `min`, `Ordering.then` for tie-breaks, `List.mergeSort` with the default order and with a custom comparison, `Array.qsort`, sorting by a field.
- **Exercise:** `race-to-the-gate`. The duels end level, so the crews race: one runner at a time down the long gallery to the inner gate, and the student ranks the runners.
  1. `compareRunners a b`: compare two runners.
  2. `podium times`: find the podium times.
  3. `rankRunners runners`: rank the runners.
  4. `place runners name`: find a runner's place.
- **Left to later concepts:** `deriving Ord` for your own types → `deriving`.
- **Not covered:** `LT`/`LE` instances from scratch, `Std.TreeMap`, stability guarantees beyond "`mergeSort` is stable".

## 6. Types and abstraction

### 29. `generics` — Generics

- **Teaches:** reading types like `List α → Option α`, explicit type parameters `(α : Type)`, implicit parameters `{α : Type}`, automatically bound type variables, writing polymorphic functions, `structure Pair (α β : Type)` and `inductive Box (α : Type)`, `id` as the simplest example.
- **Exercise:** `sealed-chests`. Behind the inner gate lies the Builders' archive, whose numbered chests hold whatever was put in them: lenses, charts, coins.
  1. `store chest item`: store an item.
  2. `swapContents a b`: swap the contents of two lockers.
  3. `mapChest f chest`: change what is inside.
  4. `takeOut chest`: take an item out.
- **Left to later concepts:** constraints such as "`α` can be printed" → `type-classes`.
- **Not covered:** universe levels (`Type u`), `Sort`, explicit `@` application.

### 30. `recursive-types` — Recursive Types

- **Teaches:** inductive types that refer to themselves, a binary `Tree α` with `leaf` and `node`, recursion over trees, an expression tree with an evaluator.
- **Exercise:** `forking-tunnels`. Under the archive, a cave forks in two again and again, and every chamber has a Builders' lamp with some hours of oil left.
  1. `Cave`: define the chart.
  2. `chamberCount cave`: count the people.
  3. `depth cave`: count the depth.
  4. `totalOil cave`: add up the salaries.
  5. `route cave`: list the route.
  6. `refill hours cave`: give everyone a raise.
- **Left to later concepts:** proofs by induction over such types → `tactics`.
- **Not covered:** nested and mutual inductives, `Nat` and `List` as inductive types (mentioned in one sentence).

### 31. `type-classes` — Type Classes

- **Teaches:** a class as an interface for many types, `class Describe (α : Type) where describe : α → String`, `instance : Describe Dog where …`, calling class methods, constrained functions with `[Describe α]`, how standard operations like `toString` and `==` are classes.
- **Exercise:** `relic-keeper`. The archive is full of working relics, lanterns and chimes, which all draw on the same store of sparks, and the student keeps account of them.
  1. `instance : Relic Lantern`: control a Lantern.
  2. `instance : Relic Chime`: control a speaker.
  3. `totalDraw relics`: add up the power.
  4. `statusLine relic`: show a status line.
  5. `mostDraw relics`: find the relic that uses the most power.
- **Left to later concepts:** standard classes and `deriving` → `deriving`. Arithmetic classes → `operator-overloading`. `Monad` → `monads`.
- **Not covered:** default methods, instance priorities, `outParam`, class inheritance with `extends`.

### 32. `deriving` — Deriving

- **Teaches:** what `Repr`, `BEq`, `Hashable`, `Ord` and `Inhabited` provide, deriving them, writing a `ToString` instance by hand (it cannot be derived), deriving versus hand-written instances (for example case-insensitive equality), using your own type as a `HashMap` key.
- **Exercise:** `scroll-catalog`. Sefa has waited her whole life for the scrolls of the Builders' archive, and the student helps her catalogue them.
  1. a `deriving` clause for `Scroll`: make scrolls comparable.
  2. `instance : ToString Scroll`: show a book.
  3. `catalog scrolls`: print the catalog.
  4. `sameScroll a b`: spot the same book.
  5. `mostCopies scrolls`: find the most common book.
- **Left to later concepts:** —
- **Not covered:** `LawfulBEq`, `Nonempty`, `SizeOf`, deriving handlers, `ToJson`.
- **Lean 4.36 notes:** verified: core derives `Repr`, `BEq`, `DecidableEq`, `Hashable`, `Ord`, `Inhabited`, `Nonempty`; `deriving ToString` is an error.
  `<` on a type that derives `Ord` needs `instance : LT T := ltOfOrd`.

### 33. `operator-overloading` — Operator Overloading

- **Teaches:** `Add`, `Sub`, `Mul`, `Neg`, `HMul` for mixing types (vector times number), `OfNat` so that literals like `0` work for your type, which class each operator uses.
- **Exercise:** `dead-reckoning`. The stacks of the archive are a maze on a grid floor, and the only way to keep track of a position is dead reckoning with vectors.
  1. `instance : Add Vec2` and `instance : Sub Vec2`: add and subtract vectors.
  2. `instance : Neg Vec2`: flip a vector.
  3. `instance : HMul Nat Vec2 Vec2`: scale a vector.
  4. `instance : OfNat Vec2 0`: write the zero vector as `0`.
  5. `course start stride strides`: plot a course.
  6. `distance a b`: measure a distance.
- **Left to later concepts:** custom operator symbols → `notation`.
- **Not covered:** `HAdd` versus `Add` beyond one paragraph, `OfScientific`, default instances.

### 34. `coercions` — Coercions

- **Teaches:** where Lean inserts conversions automatically (`Nat` to `Int`), the `↑` arrow, `Coe` instances for your own types, when a coercion does not fire and an explicit conversion is needed.
- **Exercise:** `foreign-coins`. The expedition keeps an account with the guild in coppers, and has found a jar of Builders' coins: suns, moons, stars and grains.
  1. `balanceAfter balance earned spent`: update the balance.
  2. `instance : Coe Coins Coppers`: count the coins.
  3. `canAfford jar price`: check a purchase.
  4. `debt balance`: work out the debt.
- **Left to later concepts:** —
- **Not covered:** `CoeFun`, `CoeSort`, coercion chains, `Int.toNat` versus `Int.natAbs` beyond a note.

## 7. Errors and effects

### 35. `except` — Except

- **Teaches:** `Except ε α`, `.ok` and `.error`, matching on results, error types as enumerations, `toOption`, when to use `Option` and when to use `Except`.
- **Exercise:** `counting-house`. The way on leads through the Builders' counting house, where a stone teller still keeps the accounts, pays out in tens, and says exactly why it refuses.
  1. `WithdrawError`: list the errors.
  2. `checkAmount amount`: check the amount.
  3. `withdraw balance amount`: withdraw money.
  4. `describe result`: show the outcome.
  5. `withdrawOrKeep balance amount`: keep the balance on failure.
- **Left to later concepts:** chaining failures with `do` → `do-notation`. Exceptions in `IO` → `io-errors`.
- **Not covered:** `ExceptT` (→ `monad-transformers`), `MonadExcept`.

### 36. `do-notation` — Do Notation

- **Teaches:** `do` blocks for `Option` and `Except`, `let x ← e`, nested actions `(← e)`, `return` and `pure`, `throw` in `Except`, stopping at the first `none` or error, `try … catch` in `Except`, `List.mapM`, `for` loops inside these blocks.
- **Exercise:** `archive-pass`. A stone clerk guards the stair to the inner vault, and checks the pass of every visitor field by field.
  1. `validateAge input`: check the age.
  2. `validateName input`: check the name.
  3. `validatePass name age mark`: check the whole form.
  4. `validateAll passes`: check many passes.
- **Left to later concepts:** what makes `do` work for many types → `monads`. `IO` → `io`.
- **Not covered:** `guard`, `Alternative`, `MonadExcept` in general.

### 37. `io` — Input and Output

- **Teaches:** `IO α` as a description of an action, `main : IO Unit`, `IO.println` and `IO.print`, reading a line with `(← IO.getStdin).getLine`, trimming and parsing input, loops in `IO`, keeping logic in pure functions and doing IO at the edges.
- **Exercise:** `riddle-guardian`. A guardian of brass and stone blocks the stair, asks its riddles aloud, and keeps count of the right answers.
  1. `ask number riddle`: ask a riddle.
  2. `readAnswer`: read an answer.
  3. `checkAnswer expected answer`: check an answer.
  4. `runTrial riddles`: run the quiz.
  Tests capture standard output and provide standard input.
- **Left to later concepts:** failures in `IO` → `io-errors`.
- **Not covered:** files (`IO.FS`), processes, time, randomness, `IO.mkRef` and `ST`, tasks and concurrency.
- **Lean 4.36 notes:** there is no `IO.readLine`.

### 38. `io-errors` — Errors in IO

- **Teaches:** `throw (IO.userError "…")`, `try … catch e => …`, `finally`, turning an `Except` into an `IO` error with `IO.ofExcept`, choosing between `Except` values and `IO` exceptions.
- **Exercise:** `vault-door`. The door of the inner vault opens with a four-digit code, and after three wrong codes it locks for good.
  1. `checkCode secret code`: check a code.
  2. `openVault secret code`: open the vault.
  3. `attempt secret codes`: try several codes.
  4. `validateCode input`: validate a code.
  5. `enterCode secret`: use the keypad.
- **Left to later concepts:** combining errors with state → `monad-transformers`.
- **Not covered:** `EIO`, `IO.Error` constructors, `MonadExcept`.

### 39. `monads` — Monads

- **Teaches:** that `Option`, `Except`, `IO` and `Id` share `pure` and `bind`, `>>=`, the `Monad` class, `Functor` and `<$>`, writing a `Monad` instance for a small custom type so that `do` works with it.
- **Exercise:** `expedition-journal`. From here on, every step of the expedition writes its own line in the journal, up to the check before the descent in the Builders' hoist.
  1. `Logged.pure x` and `Logged.bind m f`: write `pure` and `bind`.
  2. `instance : Monad Logged`: make `Logged` a monad.
  3. `logStep message`: log a step.
  4. `descentCheck rope load limit`: run the pre-flight check.
- **Left to later concepts:** `StateM` → `state`. Stacking monads → `monad-transformers`.
- **Not covered:** monad laws, `Applicative` and `Seq` in detail, `LawfulMonad`.

### 40. `state` — State

- **Teaches:** `StateM σ α`, `get`, `set`, `modify`, `getModify`, `run` and `run'`, loops and `mapM` inside `StateM`.
- **Exercise:** `relic-tags`. Every find from the vault gets a tag from Sefa's numbering stamp, which moves on by one each time it is used.
  1. `nextTag`: take a ticket.
  2. `issueTags count`: issue several tickets.
  3. `labelFinds names`: label the customers.
  4. `runDay start names`: run a day.
- **Left to later concepts:** state with errors → `monad-transformers`.
- **Not covered:** `ST`, `IO.Ref`, `MonadState` classes.

### 41. `monad-transformers` — Monad Transformers

- **Teaches:** combining effects with `ExceptT ε (StateM σ)` and `StateT σ IO`, `ReaderT` for configuration, running each layer (`.run`), automatic lifting of `get` and `throw` through layers.
- **Exercise:** `golem-workshop`. The last door is a slab that no crew could lift, and beside it is a workshop where the Builders assembled golems from heads, arms and wheels.
  1. `takePart part`: take a part.
  2. `buildGolem model`: build a robot.
  3. `buildAll models stock`: build all the orders.
- **Left to later concepts:** —
- **Not covered:** `MonadLift` instances by hand, `liftM`, transformer laws.

## 8. Working with bits

### 42. `fixed-width-integers` — Fixed-Width Integers

- **Teaches:** `UInt8`, `UInt16`, `UInt32`, `UInt64` and the signed `Int8` to `Int64`, wrap-around arithmetic, hex and binary literals (`0xFF`, `0b101`), `toNat`, `Nat.toUInt8` (which wraps), when to use them.
- **Exercise:** `brass-reckoner`. Behind the last door stands a reckoning machine of brass, with Ilva's notes pinned to it, and every one of its dials counts to 255 and wraps around.
  1. `increment r`: increment a register.
  2. `addWithCarry a b`: add with a carry.
  3. `toSigned r`: read a signed value.
  4. `drawer high low`: build an drawer.
  5. `countdown reading ticks`: run a reading.
- **Left to later concepts:** bit operations → `bitwise-operations`.
- **Not covered:** `BitVec`, `USize`, `ByteArray`.

### 43. `bitwise-operations` — Bitwise Operations

- **Teaches:** `&&&`, `|||`, `^^^`, `~~~`, `<<<`, `>>>`, masks, `testBit`.
- **Exercise:** `prism-lock`. The reckoner drives a lock of three colored lights, red, green and blue, and stores each color of the lock packed into one number.
  1. `pack r g b`: pack a color.
  2. `red color`, `green color` and `blue color`: read the channels.
  3. `invert color`: invert a color.
  4. `blend a b`: blend two colors.
- **Not covered:** `BitVec` and `bv_decide`.

## 9. Proofs and dependent types

### 44. `propositions` — Propositions and Proofs

- **Teaches:** `Prop` (statements) versus `Bool` (values), `=`, `∧`, `∨`, `¬`, `→` in statements, `theorem` and `example`, proofs by `rfl` and `by decide`, `axiom` for facts taken as given, using a proof of `p → q` or `∀ x, …` by applying it, `decide` turning a decidable statement into a `Bool`, why `if x < 5` works (the condition is a decidable proposition).
- **Exercise:** `arbiters-door`. The last door of the Hollow Observatory opens only to proved claims: the student reads the numerals on its plate, then proves from the expedition's known facts (axioms) who went through the door.
  1. `first_numeral : numeral 1 4 4 = 144`: read the first numeral.
  2. `two_numerals : numeral 0 8 1 = 81 ∧ numeral 2 2 5 = 225`: read two more.
  3. `doubtful_numeral : numeral 0 3 6 = 63 ∨ numeral 0 3 6 = 36`: settle a doubtful reading.
  4. `plate_nines : ∀ n ∈ plate, n % 9 = 0`: find the pattern.
  5. `allNines numbers`: check any plate.
  6. `varro_entered : Entered .varro` and `ilva_entered : Entered .ilva`: follow two trails, from the axioms.
  7. `lensBearer` and `lensBearer_entered : HasLens lensBearer ∧ Entered lensBearer`: answer the Arbiter. The student chooses the traveler, and the claim is provable for one only.
- **Left to later concepts:** statements about all numbers, and proofs of `→` and `¬` → `tactics`.
- **Not covered:** `Classical`, `propext`, universes, `Sort`.

### 45. `tactics` — Tactics

- **Teaches:** `by` blocks and reading the goal, `intro`, `exact`, `constructor`, `simp`, `omega`, `cases`, and simple `induction` on `Nat` and `List`.
- **Exercise:** `night-watch`. The rope of the hoist was cut during the night, and Tobin holds an inquest in which every step, from the watch list to the name of the saboteur, has to be proved.
  1. `double_eq (n : Nat) : double n = 2 * n`: writing `x + x` as `2 * x`.
  2. `keypad (n : Nat) : n < 5 → double n < 10 ∧ count [n, double n] = 2`: doubling on the keypad (with `intro` and `constructor`).
  3. `next_three (v : View) : v.next.next.next = v`: three presses come back.
  4. `count_append (xs ys : List α) : count (xs ++ ys) = count xs + count ys`: counting joined sums.
  5. `count_twice (xs : List α) : count (xs ++ xs) = count xs + count xs`: a sum added to itself (with `exact`).
- **Left to later concepts:** —
- **Not covered:** `rw` chains, `calc`, `grind`, `mvcgen`, writing `@[simp]` lemmas, `conv`.

### 46. `dependent-types` — Dependent Types

- **Teaches:** types that mention values, `Fin n` (a number guaranteed to be below `n`), `Vector α n` and `#v[…]` (length in the type), proof-carrying array access with `if h : i < xs.size then xs[i] else …`, functions that take a proof argument.
- **Exercise:** `seven-lanterns`. Around the Arbiter stands a ring of exactly seven lanterns, and visitors have left offerings at each of them for centuries.
  1. `lanternName lantern`: name a day.
  2. `nextLantern lantern`: go to the next day.
  3. `addOffering ring lantern offering`: add a offering.
  4. `toLantern n`: read a day number, building a `Fin 7` from a proof.
- **Left to later concepts:** values with attached facts → `subtypes`.
- **Not covered:** Σ- and Π-types by name, indexed inductive families, `Array.set` proofs beyond one example.

### 47. `subtypes` — Subtypes

- **Teaches:** `{ x : Nat // x > 0 }`, building values with `⟨n, by decide⟩`, `.val` and `.property`, "smart constructors" that return `Option` after checking a condition.
- **Exercise:** `guardians-scale`. The last bridge bears no more than 130 stone, and its guardian weighs every traveler on a scale whose readings carry the proof that the bridge will hold.
  1. `mkLoad n`: check an load.
  2. `isHeavy load`: check for adults.
  3. `addStone load`: have a addStone.
  4. `sendAlone travelers`: let travelers in.
  5. `toll load`: read a `Vector Nat 131` with no `Option`, because the load carries its bound.
- **Not covered:** `Subtype.mk` details, quotients, coercions from subtypes.

## 10. Extending the language

### 48. `notation` — Notation

- **Teaches:** `infixl`, `infixr`, `prefix`, `postfix` and `notation`, precedence numbers (`+` is 65, `*` is 70), giving a function an operator symbol.
- **Exercise:** `builders-numerals`. On the far side of the bridge, Ilva Quill teaches the student to write numbers the way the Builders did, with coils, heels and strokes.
  1. a notation `⟪c, h, s⟫`: write glyphs.
  2. `merge a b` and the operator `⊞`: combine glyphs.
  3. `times n g` and the operator `⊠`: repeat glyphs.
  4. `normalize g` and the prefix operator `♮`: tidy up.
- **Left to later concepts:** syntax with rules → `macros`.
- **Not covered:** `declare_syntax_cat` (mentioned in `macros`), unexpanders, `@[app_unexpander]`.

### 49. `macros` — Macros

- **Teaches:** `macro` rules that turn syntax into other syntax, quotations `` `(…) `` and antiquotations `$x`, `syntax` plus `macro_rules`, repetitions `$xs,*`, recursive expansions.
- **Exercise:** `spell-book`. The Arbiter obeys phrases of command, which the Builders called spells, and the student turns Ilva's book of them into a small language.
  1. `twice! s`: double a spell.
  2. `chant[s₁, s₂, …]`: chant several spells.
  3. `repeat! n s`: repeat a spell.
  4. `unless! c then a else b`: hold a spell back.
- **Not covered:** elaborators (`elab`), `MetaM`, `TermElabM`, custom tactics, because they need `import Lean`, which the runner does not allow.
  Hygiene is mentioned but not explained.
- **Lean 4.36 notes:** verified: `macro`, `syntax`, `macro_rules`, `declare_syntax_cat`, `notation`, `infixl` and `Lean.Macro.throwError` all work without `import Lean`.

---

## Planned work

### Fuller `about.md` files

- **Now:** each concept's `about.md` is identical to its `introduction.md`, apart from the heading, and `bin/sync-concept-introductions` copies `introduction.md` to the exercise's `.docs/introduction.md` once a concept is promoted.
  On Exercism, `about.md` is what a student reads after finishing the exercise, so today it adds nothing.
- **Plan:** once all 49 concepts are promoted out of `reference/`, give each `about.md` more than the introduction, one concept at a time, in the order of the table above:
  1. the edge cases the exercise skipped (for example `Nat` subtraction stopping at `0`, `xs[i]?` past the end, `HashMap` order),
  2. the functions the concept shows but no task needs (each exercise's `design.md` lists them under "Out of scope"),
  3. a link to the matching chapter of *Functional Programming in Lean* and of the Lean reference.
- **Rule:** from then on, `about.md` is no longer a copy of `introduction.md`, so a fix to one is checked against the other by hand.
- **Done when:** every `about.md` has at least one section that the introduction does not.

### Per-task test results

- **Now:** stubs use `sorry`, and both `templates/lakefile.toml` and the test runner build with warnings as errors, so the tests of one task cannot run while another task still has `sorry`.
  `LeanTest` reports results by task, but a student only sees them at the end.
  Fifteen exercises also leave a declaration for the student to write, so their tests cannot compile before that task is done either:
  a function or default (`robot-vacuum`, `storage-locker`, `coffee-order`), a type (`traffic-lights`, `character-sheet`, `garden-plots`, `org-chart`, `cash-machine`), an instance or `deriving` clause (`universal-remote`, `library-catalog`, `vector-arcade`, `pocket-money`, `flight-recorder`), or syntax (`hieroglyph-math`, `spell-book`).
  No test of a task depends on a function from a later task.
- **Options:** keep this, as the track's practice exercises do; or give concept stubs a body that compiles without a warning (for example `panic! "not implemented"` where the result type has a default value), and add every declaration to the stub.
  Proof tasks and the tasks that define a type stay all-or-nothing either way.
- **Decision (2026-12-15):** keep `sorry` for now, as the practice exercises do; revisit when the concepts are promoted.
- **Done when:** the choice is revisited at promotion, and the stubs follow it.

### Practice exercises in Learning Mode

- **Now:** no practice exercise lists a concept of this syllabus in `prerequisites` or `practices`, so Learning Mode does not unlock or recommend any of them.
- **Plan:** once the concepts are promoted, map each of the track's practice exercises to the concepts it needs and the ones it practices, in a table in this file, then copy the table into `config.json`.
- **Done when:** most practice exercises have `prerequisites`, and each concept is practiced by at least one exercise.

### Promotion out of `reference/`

- **Now:** the 49 concepts and exercises live in `reference/`, which the `configlet` workflows do not scan.
  They are drafts and may be incomplete, so the track's test and concept workflows do not check them.
  `bin/run-generator -g <slug>` writes a draft's test file into `reference/exercises/concept/<slug>/`.
  The only check on drafts is `bin/check-reference-generators`, run by the Reference workflow: a draft with a test generator must have a test file in sync with it.
- **Plan:** move them to `concepts/` and `exercises/concept/` with `"status": "wip"`, so that `configlet` checks them too, and then set them to `beta` one section at a time.
- **Done when:** `reference/` holds only this plan.

## Deliberately left out of the syllabus

These are left to practice exercises, `about.md` files, or are out of scope for the track.

- **Lean internals and the kernel**: universes, `Sort`, axioms, the kernel, compilation.
- **Advanced proofs**: `calc`, `grind`, `mvcgen`, `conv`, `Classical`, Mathlib (not available to the runner).
- **`import Lean` metaprogramming**: elaborators, `MetaM`, custom tactics (impossible in the runner).
- **Systems features**: files, processes, threads and `Task`, FFI, `unsafe`, `ByteArray`, `BitVec`.
- **Less common types**: `Sum`, `Thunk`, `Float32`, `Std.TreeMap`, `Std.DHashMap`, iterators (`Std.Iter`).
- **Structure inheritance** (`extends`) and class hierarchies.
- **Build tooling**: Lake, packages, modules beyond `import Std…`.

## Changes made while writing the exercises

All 46 new concepts are written, in `reference/concepts/` and `reference/exercises/concept/`, and every exemplar passes its generated tests on Lean v4.36.0.
The task lists above match the exercises as written.
Beyond renamed or added tasks, these choices changed the plan:

- **Stubs must compile.** A type that the stub's signatures mention in an applied form (`Locker α`, the `Device` class), or that the tests write as a literal (`Glyph`, `Vec2`, `Age`), is given in the stub, and the task to define it was dropped.
  Students still define types that the stub only names bare (`Light`, `Character`, `Plot`, `WithdrawError`, `Team`), and add the `deriving` clause of `Book`.
  A stub with such a type compiles because Lean binds an unknown name in a signature as an implicit type variable, so the instructions ask for the exact name, defined above the functions.
  They also warn that a misspelled or misplaced type name is not reported as unknown, but quietly becomes a type variable, and `generics` explains why.
- **`tail-recursion`** only needs `recursion` (it was briefly drafted with `local-definitions` too, which is already an ancestor).
- **`fixed-width-integers`** does not use lists, so that it only needs `tuples` (for the result of `addWithCarry`), which already comes after `conditionals`.
- **`deriving`** uses a `HashMap Book Nat` inside `mostCopies`, rather than in a signature, so that the stub compiles before `Book` derives `Hashable`.
- **`tactics`** proves `next_three` by `cases` instead of `max_comm`, because `omega` cannot see through `if` without `split`, which the concept does not teach.
- **`macros`** names its last macro `unless!`, because `unless` is already a keyword of `do` blocks.

The test generator gained two features for these exercises:

- A case can give the exact expression to test in a `call` field, for instances, operators, notations, `IO` actions and theorems.
- An exercise's generator can add declarations before the tests, with `conceptIntroWith`.
  The tests use this for a `BEq (Except ε α)` instance (Lean 4.36 has none), and for helpers that run `IO` actions with a given standard input.

## Lean 4.36 facts that shaped the plan

These were checked against Lean v4.36.0:

- `Int` division is Euclidean, not rounding toward zero: `(-7 : Int) / 3 = -3` (the `numbers` draft is already right).
- Lean 4 has no guards in `match` arms, so `pattern-matching` says so, and shows what to write instead.
- `String.get?` is deprecated and would fail the build, so `strings` does not use it.
- `ToString` cannot be derived, so `deriving` writes a `ToString` instance by hand.
- Metaprogramming stays at `notation` and `macros`: elaboration and custom tactics need `import Lean`.
- `Array.get?` is gone (use `xs[i]?`), and `Array.set` needs a proof (use `set!`).
- `IO.readLine` does not exist (use `(← IO.getStdin).getLine`).

[ref]: https://lean-lang.org/doc/reference/latest/
