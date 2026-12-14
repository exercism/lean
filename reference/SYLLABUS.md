# Lean track syllabus plan

This is the plan for the Lean track's concept exercises (the syllabus).
It lists every concept in the order it unlocks, and gives each one a short design brief.
It builds on the three concepts already drafted in `reference/` (`basics`, `numbers`, `booleans`).

All Lean facts below were checked against the track's toolchain, Lean v4.36.0, with the `Lean` library removed (as the test runner does), and against the [Lean Language Reference][ref].

## Goals

- Teach Lean as a **general-purpose programming language**: types, functions, data modelling, collections, errors, effects.
- Cover proofs and dependent types in a few dedicated concepts, lightly, as a taste of what makes Lean different.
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

## The syllabus at a glance

| # | Concept | Exercise | Prerequisites | Status |
|---|---|---|---|---|
| | **1. Foundations** | | | |
| 1 | `basics` | `fruit-stand` | — | drafted |
| 2 | `numbers` | `mountain-hike` | `basics` | drafted |
| 3 | `booleans` | `game-night` | `basics`, `numbers` | drafted |
| 4 | `conditionals` | `parking-garage` | `booleans` | new |
| 5 | `chars` | `cipher-wheel` | `conditionals` | new |
| 6 | `strings` | `badge-maker` | `chars` | new |
| 7 | `local-definitions` | `pizza-party` | `conditionals` | new |
| 8 | `floats` | `road-trip` | `local-definitions` | new |
| | **2. Functions** | | | |
| 9 | `function-arguments` | `coffee-order` | `local-definitions` | new |
| 10 | `higher-order-functions` | `potion-brewer` | `function-arguments` | new |
| 11 | `function-composition` | `assembly-line` | `higher-order-functions` | new |
| | **3. Modelling data** | | | |
| 12 | `pattern-matching` | `vending-machine` | `strings`, `local-definitions` | new |
| 13 | `tuples` | `star-chart` | `pattern-matching` | new |
| 14 | `enumerations` | `traffic-lights` | `pattern-matching` | new |
| 15 | `structures` | `character-sheet` | `tuples`, `enumerations` | new |
| 16 | `inductive-types` | `garden-plots` | `structures` | new |
| 17 | `namespaces` | `robot-vacuum` | `inductive-types`, `function-composition` | new |
| 18 | `option` | `dungeon-delver` | `inductive-types`, `higher-order-functions` | new |
| | **4. Lists, recursion and loops** | | | |
| 19 | `lists` | `grocery-list` | `option` | new |
| 20 | `recursion` | `freight-train` | `lists` | new |
| 21 | `tail-recursion` | `pedometer` | `recursion` | new |
| 22 | `termination` | `collatz-explorer` | `recursion` | new |
| 23 | `list-functions` | `farmers-market` | `lists`, `function-composition` | new |
| 24 | `loops` | `marathon-training` | `lists` | new |
| | **5. Collections** | | | |
| 25 | `arrays` | `cinema-seats` | `loops`, `list-functions` | new |
| 26 | `string-processing` | `log-parser` | `strings`, `list-functions`, `loops` | new |
| 27 | `hash-maps` | `score-board` | `arrays`, `namespaces` | new |
| 28 | `ordering` | `race-results` | `arrays`, `structures` | new |
| | **6. Types and abstraction** | | | |
| 29 | `generics` | `storage-locker` | `lists`, `structures` | new |
| 30 | `recursive-types` | `org-chart` | `generics`, `recursion` | new |
| 31 | `type-classes` | `universal-remote` | `generics` | new |
| 32 | `deriving` | `library-catalog` | `type-classes`, `hash-maps`, `ordering` | new |
| 33 | `operator-overloading` | `vector-arcade` | `type-classes` | new |
| 34 | `coercions` | `pocket-money` | `operator-overloading` | new |
| | **7. Errors and effects** | | | |
| 35 | `except` | `cash-machine` | `option`, `generics` | new |
| 36 | `do-notation` | `signup-form` | `except`, `loops` | new |
| 37 | `io` | `quiz-master` | `do-notation`, `string-processing` | new |
| 38 | `io-errors` | `vault-door` | `io` | new |
| 39 | `monads` | `flight-recorder` | `do-notation`, `type-classes` | new |
| 40 | `state` | `ticket-machine` | `monads` | new |
| 41 | `monad-transformers` | `robot-factory` | `state`, `io-errors` | new |
| | **8. Working with bits** | | | |
| 42 | `fixed-width-integers` | `retro-console` | `conditionals` | new |
| 43 | `bitwise-operations` | `pixel-palette` | `fixed-width-integers` | new |
| | **9. Proofs and dependent types** | | | |
| 44 | `propositions` | `proof-gym` | `recursion` | new |
| 45 | `tactics` | `equation-editor` | `propositions` | new |
| 46 | `dependent-types` | `weekly-planner` | `arrays`, `propositions` | new |
| 47 | `subtypes` | `club-bouncer` | `dependent-types`, `option` | new |
| | **10. Extending the language** | | | |
| 48 | `notation` | `hieroglyph-math` | `operator-overloading` | new |
| 49 | `macros` | `spell-book` | `notation` | new |

The order is a valid order for `config.json`: every concept comes after its prerequisites.
Sections 8 to 10 unlock early in the tree, but are listed last because few other concepts build on them.
No exercise slug collides with this track's practice exercises, or with the concept exercises of the reference tracks.

## How to read a brief

Each brief has the same parts.

- **Teaches**: what the concept's `introduction.md` covers, and what the exercise tests.
- **Exercise**: the story, and a sketch of its tasks.
  Task names are suggestions, to be refined when the exercise is written.
- **Left to later concepts**: related ideas this concept does not cover, and the concept that does.
- **Not covered**: related ideas the syllabus deliberately leaves out, and why.
- **Lean 4.36 notes**: pitfalls checked against the toolchain, where there are any.

---

## 1. Foundations

### 1. `basics` — Basics (drafted)

- **Teaches:** `def` for values and functions, explicit parameter and return types, grouping parameters of the same type (`(a b : Nat)`), calling functions with space-separated arguments, `#eval` for exploring, line and block comments, the `namespace` wrapper of every exercise file.
- **Exercise:** `fruit-stand`. Price apples, compute revenue and profit.
- **Left to later concepts:** `Nat` and `Int` details → `numbers`. Local names → `local-definitions`. Default and named arguments → `function-arguments`. Namespaces beyond the wrapper → `namespaces`.
- **Not covered:** type inference details (the track always writes types), `#check`, `#print`.
- **Lean 4.36 notes:** the drafted exemplar compiles as written.
  Tests should not have expenses above revenue, which would expose `Nat` subtraction before `numbers` teaches it.

### 2. `numbers` — Numbers (drafted)

- **Teaches:** `Nat` and `Int`, unbounded size, `+ - * / %`, truncated `Nat` subtraction, negative literals and their parentheses, Euclidean `Int` division and remainder.
- **Exercise:** `mountain-hike`. Convert times, track water and elevation.
- **Left to later concepts:** comparison operators are shown but only used from `conditionals`. Converting between `Nat` and `Int` → `coercions`. `Float` → `floats`. Fixed-size integers → `fixed-width-integers`.
- **Not covered:** `Int.tdiv`, `Int.fdiv` and other division conventions, `Nat.pow` details, `Nat.gcd` and friends (practice exercises can introduce them).
- **Lean 4.36 notes:** verified: `(-7 : Int) / 3 = -3`, `(-7 : Int) % 3 = 2`, `7 / (-3 : Int) = -2`, `7 % (-3 : Int) = 1`, `(8 : Nat) - 20 = 0`.

### 3. `booleans` — Booleans (drafted)

- **Teaches:** `Bool`, `true`, `false`, `&&`, `||`, `!`, `^^`, short-circuit evaluation, `==` and `!=` on `Bool`.
- **Exercise:** `game-night`. Decide who joins, brings snacks, or keeps score.
- **Left to later concepts:** `if` expressions and comparisons → `conditionals`. `Prop` versus `Bool` → `propositions`.
- **Not covered:** `Bool` functions such as `Bool.toNat`, `xor` as a function name.

### 4. `conditionals` — Conditionals and comparison

- **Teaches:** comparison operators `< <= > >= == !=` on numbers, `if … then … else …` as an expression with a value, both branches having the same type, `else if` chains, combining conditions with `&&` and `||`.
  The text calls the part after `if` a "condition", without claiming it must be a `Bool`.
- **Exercise:** `parking-garage`. A garage charges by the hour.
  1. `isLongStay hours`: more than 3 hours.
  2. `hourlyRate hours`: a tiered rate with `else if`.
  3. `fee hours isWeekend`: rate times hours, with a weekend surcharge.
  4. `cappedFee hours isWeekend`: the fee, but never more than the daily maximum.
- **Left to later concepts:** `if let` → `option`. `match` → `pattern-matching`. `if h : …` → `dependent-types`. Why conditions can be propositions → `propositions`. `max` and `min` → `ordering`.
- **Not covered:** `decide`, `Decidable` (named only in `propositions`).

### 5. `chars` — Characters

- **Teaches:** `Char` and literals like `'a'`, `'\n'`, comparing characters, `isAlpha`, `isDigit`, `isUpper`, `isLower`, `isAlphanum`, `isWhitespace`, `toUpper`, `toLower`, `toNat`, `Char.ofNat`.
- **Exercise:** `cipher-wheel`. Build a letter-shifting cipher one character at a time.
  1. `isCodeLetter c`: a letter that the wheel can shift.
  2. `alphabetIndex c`: position of a lowercase letter in the alphabet (`'a'` is `0`).
  3. `shiftLetter c n`: shift a lowercase letter by `n`, wrapping from `'z'` to `'a'`.
  4. `encode c n`: shift letters keeping their case, and leave everything else unchanged.
- **Left to later concepts:** strings → `strings`. Iterating over a string's characters → `string-processing`.
- **Not covered:** Unicode details beyond "a `Char` is a Unicode character", `UInt32` representation, `Char.isValidChar`.
- **Lean 4.36 notes:** `Char.ofNat` returns `'\0'` for invalid code points, so tasks only produce letters.

### 6. `strings` — Strings

- **Teaches:** string literals and escapes, `++` (and `append`), `length`, `isEmpty`, `==` and `<` on strings, `toUpper`, `toLower`, `capitalize`, `startsWith`, `endsWith`, `contains` (with a `Char`), `push`, `toString` on numbers, string interpolation `s!"…{e}…"`.
- **Exercise:** `badge-maker`. Print conference badges.
  1. `displayName first last`: the full name, with the last name in capitals.
  2. `isStaff email`: the e-mail ends with the staff domain.
  3. `badgeTitle name role`: a title built with interpolation.
  4. `badge name id role`: a full badge line, with a fallback when the role is empty.
- **Left to later concepts:** splitting, trimming, character iteration, `toList`, parsing numbers → `string-processing`.
- **Not covered:** `String.Pos` and byte positions, raw string literals, `Substring`.
- **Lean 4.36 notes:** `String.get?`, `String.get` and `String.iter` are deprecated (build failure), and `String.trim`, `String.reverse` no longer exist.
  `drop`, `take`, and `trimAscii` return a `String.Slice`, so they wait until `string-processing`.

### 7. `local-definitions` — `let` and `where`

- **Teaches:** `let x := e` (optionally with a type) to name intermediate values, several `let`s on their own lines, shadowing, helper functions defined after the body with `where`, the difference between a top-level `def` and a local name.
- **Exercise:** `pizza-party`. Plan pizzas for a party.
  1. `slicesNeeded guests appetite`: total slices.
  2. `pizzasToOrder guests appetite`: whole pizzas needed (rounding up with `let`).
  3. `leftoverSlices guests appetite`: slices left over.
  4. `partyCost guests appetite`: cost with a bulk discount, using a `where` helper.
- **Left to later concepts:** `let mut` → `loops`. Destructuring `let (a, b) := …` → `tuples`. Recursive helpers in `where` → `tail-recursion`.
- **Not covered:** `let rec` (the track uses `where`), `have` (only in `tactics`).

### 8. `floats` — Floating-point numbers

- **Teaches:** `Float` literals (`2.5`, `1e3`), arithmetic, `/` as true division, `Nat.toFloat` and `Int.toFloat`, `floor`, `ceil`, `round`, `sqrt`, converting back with `toUInt64` and `toNat`, why `0.1 + 0.2 == 0.3` is `false`.
- **Exercise:** `road-trip`. Plan fuel and time for a drive.
  1. `fuelNeeded km consumption`: litres of fuel for a distance.
  2. `fuelCost km consumption price`: cost of that fuel.
  3. `travelHours km speed`: hours of driving.
  4. `stopsNeeded km range`: refuelling stops, as a `Nat`.
- **Left to later concepts:** `UInt64` as a type → `fixed-width-integers`.
- **Not covered:** `Float32`, NaN and infinity, formatting with a chosen number of decimals, `OfScientific`.
- **Lean 4.36 notes:** `Float` prints with six decimals (`2.500000`).
  Test values must be exactly representable.

## 2. Functions

### 9. `function-arguments` — Default and named arguments

- **Teaches:** default values for parameters (`(shots : Nat := 1)`), leaving out defaulted arguments, passing arguments by name (`(shots := 2)`), named arguments in any order.
- **Exercise:** `coffee-order`. Price coffee orders.
  1. `price size shots`: with one shot by default.
  2. `price` with an optional milk surcharge, passed by name.
  3. `orderTotal`: two drinks, using named arguments to override only what changes.
- **Left to later concepts:** implicit arguments `{α : Type}` → `generics`. Instance arguments `[…]` → `type-classes`.
- **Not covered:** `optParam` and `autoParam` by name.

### 10. `higher-order-functions` — Anonymous and higher-order functions

- **Teaches:** function types (`Nat → Nat`), `fun x => e`, the `·` shorthand (`(· + 1)`), passing functions as arguments, returning functions, currying (every function takes one argument at a time), partial application.
- **Exercise:** `potion-brewer`. Combine magical effects.
  1. `applyTwice effect strength`: apply an effect twice.
  2. `boost amount`: return a function that adds `amount`.
  3. `brew effect1 effect2 strength`: apply two effects in order.
  4. `brewAll`: partially apply a brewing function to fix the base strength.
- **Left to later concepts:** `|>` and `∘` → `function-composition`. Functions over any type → `generics`. Functions on lists → `list-functions`.
- **Not covered:** `Function.const`, `flip`, `id` by name (`generics` mentions `id`).

### 11. `function-composition` — Pipelines and composition

- **Teaches:** `x |> f`, `f <| x`, `f ∘ g`, reading long pipelines top to bottom, why `<|` avoids parentheses.
- **Exercise:** `assembly-line`. Each station transforms a part number.
  1. `stationA`, `stationB`: small given transformations combined with `∘`.
  2. `fullLine`: the whole line as a composed function.
  3. `process part`: the same pipeline written with `|>`.
- **Left to later concepts:** `|>.method` → `namespaces`.
- **Not covered:** `>>=` (`monads`), point-free style as a goal in itself.

## 3. Modelling data

### 12. `pattern-matching` — Pattern matching

- **Teaches:** `match e with | p => …`, literal patterns on `Nat`, `Int`, `Char`, `String` and `Bool`, wildcard `_`, variable patterns, alternatives (`| 1 | 2 => …`), `n + 1` patterns, matching several values at once (`match a, b with`), defining functions by equations (`def f : Nat → String | 0 => … | n + 1 => …`), exhaustiveness and the error for a missing case.
- **Exercise:** `vending-machine`. Map button codes to snacks and prices.
  1. `snackName code`: match on a code number.
  2. `rowLabel c`: match on characters, with alternatives.
  3. `price code size`: match two values at once.
  4. `changeCoins amount`: equations with `n + 1` patterns.
- **Left to later concepts:** tuple patterns → `tuples`. Constructor patterns → `enumerations` and `inductive-types`. List patterns → `lists`.
- **Not covered:** guards on match arms, because **Lean 4 has no match guards** (use `if` inside the arm). As-patterns (`n@…`), inaccessible patterns, `match h : e with`.

### 13. `tuples` — Tuples

- **Teaches:** pairs `(a, b)` and their type `α × β`, `.1`, `.2`, `.fst`, `.snd`, triples as nested pairs, destructuring with `let (x, y) := p` and with `fun (x, y) => …`, tuple patterns in `match`, returning several values.
- **Exercise:** `star-chart`. Work with star coordinates.
  1. `moveBy point dx dy`: a new coordinate pair.
  2. `manhattanDistance a b`: destructure two pairs.
  3. `quadrant point`: match on a pair of signs.
  4. `brightestAndDimmest a b c`: return two results as a pair.
- **Left to later concepts:** named fields → `structures`. `Prod` as a generic type → `generics`.
- **Not covered:** `Sum` (the track models alternatives with `inductive-types`), `Prod.map`.

### 14. `enumerations` — Enumerations

- **Teaches:** `inductive T where | a | b | c`, constructors with qualified names (`Light.red`) and the `.red` shorthand when the type is known, matching on enumerations, exhaustiveness, `deriving Repr, BEq` as a recipe to print and compare values.
- **Exercise:** `traffic-lights`. Program a traffic light.
  1. `Light`: define the three colours.
  2. `next light`: the colour that follows.
  3. `canGo light`: whether cars may move.
  4. `duration light isRushHour`: seconds each colour lasts.
- **Left to later concepts:** constructors with data → `inductive-types`. What `deriving` does → `deriving`. `open` → `namespaces`.
- **Not covered:** `Fin`-based encodings, `toCtorIdx`.

### 15. `structures` — Structures

- **Teaches:** `structure` with named fields, building values with `{ x := 1, y := 2 }`, `Point.mk`, the anonymous constructor `⟨1, 2⟩`, field access `p.x`, functional update `{ p with x := 3 }`, default field values, `deriving Repr, BEq`, matching on structures.
- **Exercise:** `character-sheet`. Manage a role-playing game character.
  1. `Character`: define the structure, with a default level.
  2. `newCharacter name`: a fresh level-1 character.
  3. `takeDamage c amount`: an updated copy.
  4. `levelUp c`: update several fields at once.
- **Left to later concepts:** functions in the structure's namespace and dot calls like `c.levelUp` → `namespaces`. Type parameters → `generics`. Comparing and sorting → `ordering`.
- **Not covered:** inheritance with `extends`, structure eta, `@[ext]`.

### 16. `inductive-types` — Custom types with data

- **Teaches:** constructors that carry values (`| circle (r : Nat)`), several fields per constructor, building values, extracting data by matching, modelling "one of several shapes" (sum types), combining structures and inductives.
- **Exercise:** `garden-plots`. Plots are rectangles, circles or L-shapes.
  1. `Plot`: define the type.
  2. `area plot`: area for each shape.
  3. `fenceLength plot`: perimeter for each shape.
  4. `needsPermit plot`: combine data from a structure field and a constructor.
- **Left to later concepts:** types that contain themselves → `recursive-types`. Type parameters → `generics`.
- **Not covered:** indexed families, mutual inductive types, structural eta.

### 17. `namespaces` — Namespaces and dot notation

- **Teaches:** `namespace X … end X`, qualified names, `open X` and `open X in`, defining `def Robot.charge` to put a function in a type's namespace, calling it with dot notation (`r.charge`), `|>.charge` in pipelines, `private def`.
- **Exercise:** `robot-vacuum`. A robot vacuum moves around a room.
  1. `Robot.charge r`: called as `r.charge`.
  2. `Robot.move r dir`: move in a `Direction`.
  3. `Robot.run r`: a sequence of moves written with `|>.`.
- **Left to later concepts:** `Std` namespaces → `hash-maps`.
- **Not covered:** `section` and `variable`, `export`, `protected`, `_root_`.

### 18. `option` — Optional values

- **Teaches:** `Option α` as "maybe a value", `some x` and `none`, matching on options, `if let some x := o then … else …`, `getD`, `isSome`, `isNone`, `map`, `bind`, `<|>` (first value that is present).
- **Exercise:** `dungeon-delver`. Look up rooms and treasure.
  1. `treasureIn room`: `some` gold or `none`.
  2. `goldOrZero room`: use `getD`.
  3. `doubledLoot room`: use `map`.
  4. `keyFor door`: chain two lookups with `bind`.
- **Left to later concepts:** `Option` as a generic type → `generics`. Chaining with `do` → `do-notation`. Errors with a reason → `except`.
- **Not covered:** `get!` (panics, avoid), `Option.get` with a proof, `Option` as `Alternative`.

## 4. Lists, recursion and loops

### 19. `lists` — Lists

- **Teaches:** `[1, 2, 3]` and `List Nat`, `[]`, `::`, `++`, `length`, `isEmpty`, `head?`, `getLast?`, `xs[i]?`, `reverse`, `take`, `drop`, `contains`, `sum`, list patterns (`[]`, `[x]`, `x :: rest`).
- **Exercise:** `grocery-list`. Manage a shopping list.
  1. `addItem item list`: add to the front.
  2. `nextItem list`: the first item, if any.
  3. `describe list`: match on empty, one and many items.
  4. `mergeLists a b`: combine and count.
- **Left to later concepts:** writing recursive list functions → `recursion`. `map`, `filter`, folds → `list-functions`. Sorting → `ordering`.
- **Not covered:** `List.get` with a proof, `List.iota` and `List.enum` (removed), lazy lists.

### 20. `recursion` — Recursion

- **Teaches:** functions that call themselves, base cases, recursion on `Nat` with `n + 1` patterns and on lists with `x :: xs`, how Lean accepts a recursive function when an argument gets structurally smaller.
- **Exercise:** `freight-train`. A train is a list of wagons.
  1. `wagonCount train`: count wagons.
  2. `totalWeight train`: add up weights.
  3. `hasHazard train`: look for a hazardous wagon.
  4. `couple n wagon train`: add `n` copies of a wagon.
- **Left to later concepts:** accumulators → `tail-recursion`. When Lean cannot see the recursion ends → `termination`. Recursion over trees → `recursive-types`.
- **Not covered:** `mutual` blocks, `Nat.rec` and recursors.

### 21. `tail-recursion` — Accumulators and tail recursion

- **Teaches:** threading an accumulator, a helper `go` defined with `where`, why compiled tail calls do not grow the stack, reversing as a side effect of accumulating.
- **Exercise:** `pedometer`. Summarise a list of daily step counts.
  1. `totalSteps days`: with an accumulator.
  2. `bestDay days`: best count so far as the accumulator.
  3. `streak days goal`: longest run of days meeting a goal (two accumulators).
- **Left to later concepts:** loops with `let mut` → `loops`. Folds → `list-functions`.
- **Not covered:** how the compiler implements tail calls, `@[specialize]`.

### 22. `termination` — Termination and `partial`

- **Teaches:** why Lean requires every function to finish, that Lean often proves this itself (for example recursion on `n / 10`), reading a "failed to prove termination" error, `termination_by` to name the decreasing measure, `decreasing_by` with a hint, `partial def` as an escape hatch and what it costs (no reasoning about the function, the return type must be inhabited).
- **Exercise:** `collatz-explorer`. Explore number sequences.
  1. `digitSum n`: recursion on `n / 10` (accepted automatically).
  2. `gcd a b`: needs `termination_by b` and a given `decreasing_by` hint.
  3. `collatzSteps n`: impossible to prove, so `partial`.
- **Left to later concepts:** what a proof is → `propositions`. `omega` → `tactics`.
- **Not covered:** well-founded relations, lexicographic measures, `WellFounded.fix`, `unsafe`, `implemented_by`.
- **Lean 4.36 notes:** verified: `n / 10` recursion and a `hi - lo` binary search are accepted with no annotation.
  `gcd` on `a % b` fails without help.
  A hypothesis used only inside `decreasing_by` triggers the unused-variable warning, so the brief's hint uses `have` inside the body instead.
  `partial` fails on a type without an `Inhabited` or `Nonempty` instance.

### 23. `list-functions` — List functions

- **Teaches:** `map`, `filter`, `foldl`, `foldr`, `any`, `all`, `find?`, `filterMap`, `zip`, `zipWith`, `partition`, chaining them with `|>`.
- **Exercise:** `farmers-market`. Analyse a day of sales.
  1. `prices items`: map to prices.
  2. `organicOnly items`: filter.
  3. `revenue items`: fold.
  4. `firstSoldOut items`: `find?`.
  5. `report items`: a pipeline of several functions.
- **Left to later concepts:** `mergeSort` → `ordering`. Functions on any element type → `generics`. `mapM` → `do-notation`.
- **Not covered:** `List.enum` (removed, use `zipIdx`), `List.bind`/`flatMap`, laziness.

### 24. `loops` — `do`, `let mut`, `for` and `while`

- **Teaches:** imperative-style code in pure functions with `Id.run do`, `let mut` and reassignment with `:=`, `for x in xs do`, ranges `0...n` and `1...=n`, `while`, `break`, `continue`, early `return`, `if` without `else` inside `do`.
  The text stresses that values are still immutable: `let mut` only rebinds a local name.
- **Exercise:** `marathon-training`. Plan weekly runs.
  1. `totalDistance runs`: `for` with a mutable sum.
  2. `weeksToGoal start increase goal`: `while`.
  3. `firstLongRun runs`: early `return` with an option.
  4. `trainingPlan weeks`: a `for` loop over a range that builds a list.
- **Left to later concepts:** `do` with `Option`, `Except` and `IO` → `do-notation` and `io`. What `Id` is → `monads`.
- **Not covered:** `repeat`, nested-action rules in detail, `ForIn` instances for custom types.
- **Lean 4.36 notes:** `0...5`, `1...=5`, and `[0:5]` all work in `for`.
  The reference manual documents the `...` family, so the track uses it.

## 5. Collections

### 25. `arrays` — Arrays

- **Teaches:** `#[1, 2, 3]` and `Array Nat`, `size`, `xs[i]?`, `xs[i]!` (and that it panics), `push`, `pop`, `set!`, `modify`, `map`, `foldl`, `toList`, `List.toArray`, looping over arrays, when to prefer `Array` (fast indexing, in-place updates when not shared) over `List`.
- **Exercise:** `cinema-seats`. Manage a row of seats.
  1. `seatAt row i`: safe lookup.
  2. `book row i`: mark a seat as taken.
  3. `freeSeats row`: count free seats.
  4. `bestFreeSeat row`: the free seat closest to the middle.
- **Left to later concepts:** indexing with a proof (`xs[i]` with `h : i < xs.size`) → `dependent-types`. Sorting → `ordering`. `Vector` → `dependent-types`.
- **Not covered:** `Array.get?` (gone), `Subarray`, `ByteArray`, `FloatArray`, performance internals.
- **Lean 4.36 notes:** `Array.set` needs a proof, so the track uses `set!` until `dependent-types`.

### 26. `string-processing` — String processing

- **Teaches:** `for c in s do`, `toList` and `String.ofList`, `any`, `all`, `map`, `foldl` on strings, `splitOn`, `intercalate`, `String.join`, `replace`, `toNat?` and `toInt?`, slices: `trimAscii`, `drop` and `take` return a `String.Slice`, and `.copy` turns it back into a `String`.
- **Exercise:** `log-parser`. Clean up and read log lines.
  1. `level line`: the text before the first `:`.
  2. `message line`: the trimmed text after it.
  3. `errorCode line`: a number at the end, if any (`toNat?`).
  4. `reformat line`: rebuild the line in a new format.
- **Left to later concepts:** reading lines from input → `io`.
- **Not covered:** `String.Pos`, `String.split` with iterators (mentioned only), regular expressions, Unicode normalisation.
- **Lean 4.36 notes:** `String.mk` is deprecated, use `String.ofList`.
  `String.split` returns an iterator of slices, so the exercise uses `splitOn`.

### 27. `hash-maps` — Hash maps and sets

- **Teaches:** `import Std.Data.HashMap`, `Std.HashMap String Nat`, the empty map `{}`, `insert`, `m[k]?`, `getD`, `contains`, `erase`, `alter`, `modify`, `fold`, `toList`, `ofList`, `size`, and `Std.HashSet` briefly.
- **Exercise:** `score-board`. Keep scores for a tournament.
  1. `addPlayer board name`: insert with zero points.
  2. `scoreOf board name`: lookup with a default.
  3. `recordWin board name`: `alter` or `modify`.
  4. `totalPoints board`: `fold`.
- **Left to later concepts:** using your own type as a key (`Hashable`) → `deriving`.
- **Not covered:** `Std.TreeMap` and `Std.DHashMap`, hashing internals, iteration order (unspecified).
- **Lean 4.36 notes:** there is no `HashMap.empty`; use `{}`, `∅` or `ofList`.

### 28. `ordering` — Comparing and sorting

- **Teaches:** `compare` and the `Ordering` type (`.lt`, `.eq`, `.gt`), `max` and `min`, `Ordering.then` for tie-breaks, `List.mergeSort` with the default order and with a custom comparison, `Array.qsort`, sorting by a field.
- **Exercise:** `race-results`. Rank runners in a race.
  1. `faster a b`: compare two times.
  2. `podium times`: the three best times, sorted.
  3. `rankRunners runners`: sort structures by time, then by name.
- **Left to later concepts:** `deriving Ord` for your own types → `deriving`.
- **Not covered:** `LT`/`LE` instances from scratch, `Std.TreeMap`, stability guarantees beyond "`mergeSort` is stable".

## 6. Types and abstraction

### 29. `generics` — Type parameters

- **Teaches:** reading types like `List α → Option α`, explicit type parameters `(α : Type)`, implicit parameters `{α : Type}`, automatically bound type variables, writing polymorphic functions, `structure Pair (α β : Type)` and `inductive Box (α : Type)`, `id` as the simplest example.
- **Exercise:** `storage-locker`. A locker can hold any kind of item.
  1. `Locker α`: a generic structure.
  2. `store item`: build a locker.
  3. `swapContents a b`: swap the contents of two lockers.
  4. `mapLocker f l`: change what is inside.
- **Left to later concepts:** constraints such as "`α` can be printed" → `type-classes`.
- **Not covered:** universe levels (`Type u`), `Sort`, explicit `@` application.

### 30. `recursive-types` — Recursive types

- **Teaches:** inductive types that refer to themselves, a binary `Tree α` with `leaf` and `node`, recursion over trees, an expression tree with an evaluator.
- **Exercise:** `org-chart`. A company's reporting structure is a tree.
  1. `headcount chart`: count people.
  2. `depth chart`: levels of management.
  3. `payroll chart`: sum salaries.
  4. `names chart`: list names in order.
- **Left to later concepts:** proofs by induction over such types → `tactics`.
- **Not covered:** nested and mutual inductives, `Nat` and `List` as inductive types (mentioned in one sentence).

### 31. `type-classes` — Type classes

- **Teaches:** a class as an interface for many types, `class Describe (α : Type) where describe : α → String`, `instance : Describe Dog where …`, calling class methods, constrained functions with `[Describe α]`, how standard operations like `toString` and `==` are classes.
- **Exercise:** `universal-remote`. One remote controls several kinds of devices.
  1. `Device` class with `powerUsage` and `label`.
  2. instances for `TV` and `Speaker`.
  3. `totalPower devices` for any device type.
  4. `statusLine device` using `[Device α]`.
- **Left to later concepts:** standard classes and `deriving` → `deriving`. Arithmetic classes → `operator-overloading`. `Monad` → `monads`.
- **Not covered:** default methods, instance priorities, `outParam`, class inheritance with `extends`.

### 32. `deriving` — Standard classes and `deriving`

- **Teaches:** what `Repr`, `BEq`, `Hashable`, `Ord`, `DecidableEq` and `Inhabited` provide, deriving them, writing a `ToString` instance by hand (it cannot be derived), deriving versus hand-written instances (for example case-insensitive equality), using your own type as a `HashMap` key.
- **Exercise:** `library-catalog`. Catalogue books.
  1. `Book`: derive what is needed to compare and sort books.
  2. `instance : ToString Book`: a readable label.
  3. `sameBook a b`: a hand-written `BEq` ignoring case.
  4. `copiesByBook books`: a `HashMap Book Nat`.
- **Left to later concepts:** —
- **Not covered:** `LawfulBEq`, `Nonempty`, `SizeOf`, deriving handlers, `ToJson`.
- **Lean 4.36 notes:** verified: core derives `Repr`, `BEq`, `DecidableEq`, `Hashable`, `Ord`, `Inhabited`, `Nonempty`; `deriving ToString` is an error.
  `<` on a type that derives `Ord` needs `instance : LT T := ltOfOrd`.

### 33. `operator-overloading` — Operators for your own types

- **Teaches:** `Add`, `Sub`, `Mul`, `Neg`, `HMul` for mixing types (vector times number), `OfNat` so that literals like `0` work for your type, which class each operator uses.
- **Exercise:** `vector-arcade`. Move sprites in a 2D game.
  1. `Vec2` with `+` and `-`.
  2. scaling with `*` by a `Nat` (`HMul`).
  3. `0` as the zero vector (`OfNat`).
  4. `trajectory start velocity steps`.
- **Left to later concepts:** custom operator symbols → `notation`.
- **Not covered:** `HAdd` versus `Add` beyond one paragraph, `OfScientific`, default instances.

### 34. `coercions` — Coercions

- **Teaches:** where Lean inserts conversions automatically (`Nat` to `Int`), the `↑` arrow, `Coe` instances for your own types, when a coercion does not fire and an explicit conversion is needed.
- **Exercise:** `pocket-money`. Pocket money is a `Nat`, a balance can go negative.
  1. `balanceAfter allowance spent`: mix `Nat` and `Int`.
  2. `Coe Coins Cents`: convert coin counts.
  3. `canAfford`: use coerced values in comparisons.
- **Left to later concepts:** —
- **Not covered:** `CoeFun`, `CoeSort`, coercion chains, `Int.toNat` versus `Int.natAbs` beyond a note.

## 7. Errors and effects

### 35. `except` — Error values with `Except`

- **Teaches:** `Except ε α`, `.ok` and `.error`, matching on results, error types as enumerations, `toOption`, when to use `Option` and when to use `Except`.
- **Exercise:** `cash-machine`. An ATM withdraws money.
  1. `WithdrawError`: an enumeration of failures.
  2. `checkAmount amount`: positive and a multiple of 10.
  3. `withdraw balance amount`: `.ok` new balance or `.error`.
  4. `describe result`: match on the outcome.
- **Left to later concepts:** chaining failures with `do` → `do-notation`. Exceptions in `IO` → `io-errors`.
- **Not covered:** `ExceptT` (→ `monad-transformers`), `MonadExcept`.

### 36. `do-notation` — Chaining with `do`

- **Teaches:** `do` blocks for `Option` and `Except`, `let x ← e`, nested actions `(← e)`, `return` and `pure`, `throw` in `Except`, stopping at the first `none` or error, `try … catch` in `Except`, `List.mapM`, `for` loops inside these blocks.
- **Exercise:** `signup-form`. Validate a sign-up form.
  1. `validateAge s`: parse and check.
  2. `validateName s`: non-empty and letters only.
  3. `validateForm name age email`: combine with `do`.
  4. `validateAll forms`: `mapM`.
- **Left to later concepts:** what makes `do` work for many types → `monads`. `IO` → `io`.
- **Not covered:** `guard`, `Alternative`, `MonadExcept` in general.

### 37. `io` — Input and output

- **Teaches:** `IO α` as a description of an action, `main : IO Unit`, `IO.println` and `IO.print`, reading a line with `(← IO.getStdin).getLine`, trimming and parsing input, loops in `IO`, keeping logic in pure functions and doing IO at the edges.
- **Exercise:** `quiz-master`. Run a quiz at the terminal.
  1. `ask question`: print a question.
  2. `readAnswer`: read and trim a line.
  3. `checkAnswer expected given`: pure scoring.
  4. `runQuiz questions`: ask everything and print the score.
  Tests capture standard output and provide standard input.
- **Left to later concepts:** failures in `IO` → `io-errors`.
- **Not covered:** files (`IO.FS`), processes, time, randomness, `IO.mkRef` and `ST`, tasks and concurrency.
- **Lean 4.36 notes:** there is no `IO.readLine`.

### 38. `io-errors` — Errors in `IO`

- **Teaches:** `throw (IO.userError "…")`, `try … catch e => …`, `finally`, turning an `Except` into an `IO` error with `IO.ofExcept`, choosing between `Except` values and `IO` exceptions.
- **Exercise:** `vault-door`. Open a bank vault with a code.
  1. `checkCode code`: throw on a wrong code.
  2. `openVault code`: catch and report.
  3. `attempt codes`: stop after three failures, always logging with `finally`.
- **Left to later concepts:** combining errors with state → `monad-transformers`.
- **Not covered:** `EIO`, `IO.Error` constructors, `MonadExcept`.

### 39. `monads` — The monad pattern

- **Teaches:** that `Option`, `Except`, `IO` and `Id` share `pure` and `bind`, `>>=`, the `Monad` class, `Functor` and `<$>`, writing a `Monad` instance for a small custom type so that `do` works with it.
- **Exercise:** `flight-recorder`. A `Logged α` value carries a result and a list of log lines.
  1. `Logged.pure` and `Logged.bind`.
  2. `instance : Monad Logged`.
  3. `logStep msg`.
  4. `flightCheck`: a `do` block in the new monad.
- **Left to later concepts:** `StateM` → `state`. Stacking monads → `monad-transformers`.
- **Not covered:** monad laws, `Applicative` and `Seq` in detail, `LawfulMonad`.

### 40. `state` — State with `StateM`

- **Teaches:** `StateM σ α`, `get`, `set`, `modify`, `getModify`, `run` and `run'`, loops and `mapM` inside `StateM`.
- **Exercise:** `ticket-machine`. Hand out numbered tickets.
  1. `nextTicket`: return and advance the counter.
  2. `issueTickets n`.
  3. `labelCustomers names`: `mapM` with state.
- **Left to later concepts:** state with errors → `monad-transformers`.
- **Not covered:** `ST`, `IO.Ref`, `MonadState` classes.

### 41. `monad-transformers` — Monad transformers

- **Teaches:** combining effects with `ExceptT ε (StateM σ)` and `StateT σ IO`, `ReaderT` for configuration, running each layer (`.run`), automatic lifting of `get` and `throw` through layers.
- **Exercise:** `robot-factory`. Assemble robots from a parts inventory that can run out.
  1. `takePart part`: state plus failure.
  2. `buildRobot model`.
  3. `buildAll models`: stop at the first failure and report the stock left.
- **Left to later concepts:** —
- **Not covered:** `MonadLift` instances by hand, `liftM`, transformer laws.

## 8. Working with bits

### 42. `fixed-width-integers` — Fixed-width integers

- **Teaches:** `UInt8`, `UInt16`, `UInt32`, `UInt64` and the signed `Int8` to `Int64`, wrap-around arithmetic, hex and binary literals (`0xFF`, `0b101`), `toNat`, `Nat.toUInt8` (which wraps), when to use them.
- **Exercise:** `retro-console`. Emulate the 8-bit registers of an old console.
  1. `increment r`: wraps from 255 to 0.
  2. `addWithCarry a b`: result and whether it overflowed.
  3. `toSigned r`: read a byte as a signed value.
- **Left to later concepts:** bit operations → `bitwise-operations`.
- **Not covered:** `BitVec`, `USize`, `ByteArray`.

### 43. `bitwise-operations` — Bitwise operations

- **Teaches:** `&&&`, `|||`, `^^^`, `~~~`, `<<<`, `>>>`, masks, `testBit`.
- **Exercise:** `pixel-palette`. Pack colours into a `UInt32`.
  1. `pack r g b`.
  2. `red`, `green`, `blue`: extract channels.
  3. `invert colour`.
  4. `blend a b`.
- **Not covered:** `BitVec` and `bv_decide`.

## 9. Proofs and dependent types

### 44. `propositions` — Propositions and proofs

- **Teaches:** `Prop` (statements) versus `Bool` (values), `=`, `∧`, `∨`, `¬`, `→` in statements, `theorem` and `example`, proofs by `rfl` and `by decide`, `decide` turning a decidable statement into a `Bool`, why `if x < 5` works (the condition is a decidable proposition).
- **Exercise:** `proof-gym`. Prove facts about given functions.
  1. `double_three : double 3 = 6` by `rfl`.
  2. `small_is_small : isSmall 3 = true` by `decide`.
  3. a conjunction proved with `⟨_, _⟩`.
  4. a `decide`-able fact about a finite list.
- **Left to later concepts:** statements about all numbers → `tactics`.
- **Not covered:** `Classical`, `propext`, universes, `Sort`.

### 45. `tactics` — Tactic proofs

- **Teaches:** `by` blocks and reading the goal, `intro`, `exact`, `constructor`, `simp`, `omega`, `cases`, and simple `induction` on `Nat` and `List`.
- **Exercise:** `equation-editor`. Prove that a few list and number functions behave as promised.
  1. `double_eq n : double n = 2 * n` with `simp` and `omega`.
  2. `length_append` by `induction`.
  3. `max_comm` with `cases` or `omega`.
- **Left to later concepts:** —
- **Not covered:** `rw` chains, `calc`, `grind`, `mvcgen`, writing `@[simp]` lemmas, `conv`.

### 46. `dependent-types` — Types that depend on values

- **Teaches:** types that mention values, `Fin n` (a number guaranteed to be below `n`), `Vector α n` and `#v[…]` (length in the type), proof-carrying array access with `if h : i < xs.size then xs[i] else …`, functions that take a proof argument.
- **Exercise:** `weekly-planner`. A week is a `Vector` of 7 days.
  1. `dayName (d : Fin 7)`.
  2. `addTask plan d task`: always in range.
  3. `taskAt plan i`: from a plain `Nat`, with `if h :`.
- **Left to later concepts:** values with attached facts → `subtypes`.
- **Not covered:** Σ- and Π-types by name, indexed inductive families, `Array.set` proofs beyond one example.

### 47. `subtypes` — Subtypes

- **Teaches:** `{ x : Nat // x > 0 }`, building values with `⟨n, by decide⟩`, `.val` and `.property`, "smart constructors" that return `Option` after checking a condition.
- **Exercise:** `club-bouncer`. Only valid guests get in.
  1. `Age`: ages up to 130.
  2. `mkAge n`: `Option Age`.
  3. `isAdult age`.
  4. `admit guests`: keep the guests with a valid age.
- **Not covered:** `Subtype.mk` details, quotients, coercions from subtypes.

## 10. Extending the language

### 48. `notation` — Custom notation

- **Teaches:** `infixl`, `infixr`, `prefix`, `postfix` and `notation`, precedence numbers (`+` is 65, `*` is 70), giving a function an operator symbol.
- **Exercise:** `hieroglyph-math`. Decode an ancient number system with its own symbols.
  1. an infix operator for "combine".
  2. a prefix operator.
  3. a `notation` for a three-part expression.
- **Left to later concepts:** syntax with rules → `macros`.
- **Not covered:** `declare_syntax_cat` (mentioned in `macros`), unexpanders, `@[app_unexpander]`.

### 49. `macros` — Macros

- **Teaches:** `macro` rules that turn syntax into other syntax, quotations `` `(…) `` and antiquotations `$x`, `syntax` plus `macro_rules`, repetitions `$xs,*`, recursive expansions.
- **Exercise:** `spell-book`. Write spells as a tiny language.
  1. `twice! e`.
  2. `spells[ … ]`: a list-like literal.
  3. `unless c then e`.
- **Not covered:** elaborators (`elab`), `MetaM`, `TermElabM`, custom tactics, because they need `import Lean`, which the runner does not allow.
  Hygiene is mentioned but not explained.
- **Lean 4.36 notes:** verified: `macro`, `syntax`, `macro_rules`, `declare_syntax_cat`, `notation`, `infixl` and `Lean.Macro.throwError` all work without `import Lean`.

---

## Deliberately left out of the syllabus

These are left to practice exercises, `about.md` files, or are out of scope for the track.

- **Lean internals and the kernel**: universes, `Sort`, axioms, the kernel, compilation.
- **Advanced proofs**: `calc`, `grind`, `mvcgen`, `conv`, `Classical`, Mathlib (not available to the runner).
- **`import Lean` metaprogramming**: elaborators, `MetaM`, custom tactics (impossible in the runner).
- **Systems features**: files, processes, threads and `Task`, FFI, `unsafe`, `ByteArray`, `BitVec`.
- **Less common types**: `Sum`, `Thunk`, `Float32`, `Std.TreeMap`, `Std.DHashMap`, iterators (`Std.Iter`).
- **Structure inheritance** (`extends`) and class hierarchies.
- **Build tooling**: Lake, packages, modules beyond `import Std…`.

## Changes from the concept tree in the project instructions

The project instructions hold an older tree (sections 1 to 18).
This plan replaces it.
The main changes are below.

- **Aligned with the drafts in `reference/`**: concepts use Exercism slugs (`basics`, `numbers`, `booleans`), and `if` moved out of `booleans` into its own `conditionals` concept, as in the drafts.
- **More general-purpose material**: added `loops` (`let mut`, `for`, `while`), `arrays`, `string-processing`, `hash-maps`, `ordering`, `operator-overloading`, `fixed-width-integers`, `bitwise-operations`, `io-errors`.
- **Lighter proofs and dependent types**: five concepts (`termination`, `propositions`, `tactics`, `dependent-types`, `subtypes`) instead of sixteen across old sections 13 to 16.
- **Merged small concepts**: currying, partial application and anonymous functions are one concept; the three `Option` concepts are one; "Defining functions" is part of `basics`.
- **Metaprogramming**: kept to `notation` and `macros`; elaboration and custom tactics need `import Lean`.

These corrections apply to the old tree, and were checked against Lean v4.36.0:

- `Int` division is Euclidean, not rounding towards zero: `(-7 : Int) / 3 = -3` (the `numbers` draft is already right).
- Lean 4 has no guards in `match` arms, so the old "Guards and nested patterns" concept cannot exist as described.
- `String.get?` is deprecated and would fail the build, so the old 1.5 scope cannot use it.
- `ToString` cannot be derived, so the old 5.3 scope cannot teach `deriving ToString`.
- `Array.get?` is gone (use `xs[i]?`), and `Array.set` needs a proof (use `set!`).
- `IO.readLine` does not exist (use `(← IO.getStdin).getLine`).

[ref]: https://lean-lang.org/doc/reference/latest/
