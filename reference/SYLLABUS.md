# Lean track syllabus plan

This is the plan for the Lean track's concept exercises (the syllabus).
It lists every concept in the order it unlocks, and gives each one a short design brief.
The 64 concepts are in `concepts/`, and their exercises are in `exercises/concept/`, with the status `wip` in `config.json` (concepts and exercises alike).

All Lean facts below were checked against the track's toolchain, Lean v4.36.0, with the `Lean` library removed (as the test runner does), and against the [Lean Language Reference][ref].

## Goals

- Teach Lean as a **general-purpose programming language**: types, functions, data modeling, collections, errors, effects, and the tools of everyday programs (files, random numbers, shared state, tasks).
- Cover proofs and dependent types in a few dedicated concepts, lightly, as a feature that improves the code: a theorem about a function is a test that covers every input and cannot be skipped, and a type can carry a fact so that the code never checks it again.
- Write for high school or college students who know some programming (for example Python or JavaScript), but not necessarily functional programming.
- Keep text simple, in the tone of the Elm, Julia, Tcl, Factor and x86-64 Assembly tracks.
- Take the time to explain an idea, in the manner of the concepts of the x86-64 Assembly and RISC-V tracks: an introduction says what problem an idea solves before it shows how to write it, defines each term where it first appears, and walks through an example step by step, with a table where one helps.
  This matters most for the concepts with a name for being abstract: `functors`, `monads`, `applicatives` and `alternatives`.
  All 64 concepts are written this way ("Introductions and `about.md` files revised on 2026-12-21").
- Let the length follow the difficulty: a simple concept, such as `booleans` or `function-arguments`, gets a short text, and a hard or abstract one, such as `recursion`, `propositions` or `monads`, gets the room that it needs.
- Before writing a concept, settle what it aims to teach, and what a student who comes from Python, JavaScript or Java will stumble on at that point of the syllabus, and write for that.
- Keep `introduction.md` to the point: the central idea, and what the student needs to solve the exercise.
  `about.md`, which the student reads after the exercise, holds the whole introduction and adds to it: edge cases, further functions, and more advanced material.
- Pair every concept with exactly one concept exercise, and make each exercise a chapter of one continuous story ("The story" below).
- Keep instructions and hints from giving the answer away ("Instructions and hints" below).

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
  Where the story is an investigation, what is known is given as `axiom`s, and the student defines the answer as a constant and proves a theorem about it that only holds for the right answer.
  The stub marks that constant as `noncomputable`, and the tests check the theorem only (rule 3 of the accretive stubs below).
  What such an exercise gives (types, definitions and axioms) is in `Extra.lean`, listed as an `editor` file in `.meta/config.json`, as in the practice exercise `reverse-list`: the student reads it in the online editor and cannot change it there, so a given fact cannot be weakened.
  `Extra.lean` opens the exercise's namespace again, so the names are the same as if they were in the student's file, which imports it (`arbiters-door`, `night-watch`).
  The tests also check the given definitions on a few values, for a student who works locally and edits the file.
  A student who wants to cheat still can (with `set_option warn.sorry false`, or an `axiom`); Exercism does not try to stop that.
- Stubs follow the style of the track's practice exercises: each body is `sorry --remove this line and implement the function` (or `the proof`, `the method`), with a `/-- … -/` doc comment above the declaration.
  The test runner builds with `lake --wfail`, so a `sorry` anywhere stops the whole test file from compiling: a student sees test results only once every task is done.
  "Per-task test results" under "Planned work" describes what is missing.
- Every exercise is accretive as far as the stub can make it: once tasks 1 to K are done as the instructions say, and the rest of the stub is untouched, the test file compiles, and the tests of tasks 1 to K pass when they are run on their own.
  Three rules follow.
  1. The stub declares everything that a test of task 2 or later names: each function with its final signature and default values, and each instance as an `instance … where` block whose methods are `sorry`.
  2. What a stub cannot declare is the work of task 1: a type that the student defines, a `deriving` clause, a declaration that the student writes without a stub (`clockwork-scout`, `sealed-chests`, `relic-keeper`, `foreign-coins`, `expedition-journal`), and syntax (`builders-numerals`).
     `spell-book` is the exception: its stub holds a placeholder macro for each later spell, which stands for a string.
  3. No constant is left as `sorry` after task 1.
     A compiled constant is computed when the program starts, and `sorry` stops the program there with `INTERNAL PANIC: executed 'sorry'`, before any test runs.
     The same holds for an instance without parameters whose method is a value, such as `OfNat Vec2 0`.
     Such a declaration belongs to task 1 (`cartographers-ledger`, `dead-reckoning`), or it is `noncomputable` and no test computes with it (the answers of `arbiters-door` and `night-watch`).
     A constant whose type is a function or an `IO` action is safe, because nothing is computed before it is called.

## The story

The 64 exercises are the chapters of one story, "The Cartographer's Trail", a mystery with a touch of the fantastic.
The student is the apprentice of the mapmaker Ilva Quill of Saltmere, who has vanished and left a journal in cipher.
The trail leads up the river Wend and through the Glass Marsh to the Hollow Observatory, a ruin of the Builders, and down to the Arbiter, a machine that accepts no claim without a proof.

- **Cast:** Ilva Quill; Tobin Reed, a guide; Sefa Orrin, a scholar of the Builders' script; Brann, a clockmaker; and Captain Varro of the Gilded Compass, a rival.
- **Acts:** each of the first ten sections below is one act, and the table gives its name.
  Sections 11 to 13 hold side chapters that were added later: each is set in the act where its concept unlocks, and its brief says where.
- **A chapter relies only on chapters that the student has already read.** The syllabus is a tree, so students do not meet the exercises in the order of the table.
  An exercise opens with a short paragraph that places it, and that paragraph may only build on the chapters of the concepts that come before it in the tree, directly or through other concepts.
  Anything else it needs (a person, a place, an event), it says itself.
- **Main line:** 35 chapters lead to the ending, `spell-book`: the concept `macros` and every concept that comes before it in the tree.
  Nobody reaches the ending without all of them, so they carry the plot and every clue that the ending needs.
- **Side chapters:** the other 29 are episodes off the main line (the table marks them "side"): the 15 chapters of sections 11 to 13, and `steam-launch`, `sleeping-griffin`, `brass-reckoner`, `prism-lock`, `long-march`, `bottomless-stair`, `riddle-duels`, `race-to-the-gate`, `forking-tunnels`, `scroll-catalog`, `foreign-coins`, `relic-tags`, `golem-workshop` and `night-watch`.
  A student can finish the story without them, so no main-line chapter relies on one.
  A side chapter may build on the chapters before it, tell an adventure of its own, or repeat a clue that the main line also gives: the skipper of the Heron and the innkeeper of the Sleeping Griffin both saw Ilva pass, as the ferryman and the clerk of `ferry-toll` and `travel-papers` did, and the notes on the reckoner of `brass-reckoner` show that Ilva was in the ruin, as the chalk mark of `star-chart` does.
  `riddle-duels` and `race-to-the-gate` form one episode (the race settles the duels), and so do `brass-reckoner` and `prism-lock`.
  A side chapter may follow another side chapter: `marker-stones` records the course of the race, `punched-tape` goes on behind the prism lock, `many-hands` goes on in the vault of `relic-tags`, `wayfinder` leaves from the foot of the hoist of `hoist-manifest`, and `endless-scroll` is set in a niche of the archive of `sealed-chests`.
  The tablet of `wax-tablets` repeats that Ilva passed the vault door, which the main line shows at the Arbiter's door.
- **Story prerequisites:** seven prerequisites are there for the story, not for the Lean in the exercise, and each exercise's `design.md` says so.

  | Concept | Prerequisite | Why |
  |---|---|---|
  | `pattern-matching` | `function-composition` | Tobin has guided the student through the marsh (`potion-brewer`), and Brann soon joins "after his lens" (`lens-grinder`). |
  | `option` | `namespaces` | The rooms of `dungeon-delver` are on the map that the scout of `clockwork-scout` brings back. |
  | `hash-maps` | `string-processing` | Varro's crew returns while the student reads the log of `captains-log`. |
  | `ordering` | `hash-maps` | The race of `race-to-the-gate` settles the duels of `riddle-duels`. |
  | `monads` | `io-errors` | The hoist of `expedition-journal` hangs behind the door of `vault-door`. |
  | `propositions` | `monads` | The Arbiter's door lies below the hoist, and its plate is the one on the rubbing in Varro's camp (`captains-log`). |
  | `notation` | `subtypes` | Ilva waits on the far side of the bridge of `guardians-scale`. |

- **Clues for the ending:** the main line plants the two facts that `arbiters-door` turns into axioms, and both chapters are among its ancestors.
  Ilva's lens case in the workshop was empty (`lens-grinder`), so she carries her lens, and Varro's crew left a rubbing of a bronze plate of numerals in its camp (`captains-log`), which is the plate on the Arbiter's door.
  From these the student proves that both went through the door, and `builders-numerals` says why: Ilva came to keep the Arbiter from Varro.
- **Proof exercises are investigations.** In `arbiters-door` and `night-watch`, the known facts are axioms, each task proves one step, and the last task has the student name the answer and prove it.
  The inquest of `night-watch` is the only place that says who the saboteur is, so no other exercise names them.
- **Kept names:** seven exercises keep the slug they had before the story (`mountain-hike`, `cipher-wheel`, `potion-brewer`, `star-chart`, `dungeon-delver`, `vault-door`, `spell-book`).

## Instructions and hints

- Instructions say just enough to understand the task: the name, the parameters and what the result means.
  What a student needs to know to solve a task is in the concept's introduction.
  Instructions name a technique only when the technique is the concept and the tests cannot enforce it (for example "write every function with recursion").
- Hints never contain the code of a task, its formula or its steps.
  A hint says where to look, or points at a detail of Lean that is easy to miss: a quirk, a trap or a surprising behavior.
  It names a function only when the behavior of that function is the surprise.
- A task has at most two hints, and may have none, in which case `hints.md` leaves its section out.
- Every `hints.md` links to the Lean reference, and to *Functional Programming in Lean* where it has a matching chapter.

## The syllabus at a glance

| # | Concept | Exercise | Prerequisites | Story |
|---|---|---|---|---|
| | **1. Foundations** (Act 1: Saltmere) | | | |
| 1 | `basics` | `cartographers-ledger` | — | main |
| 2 | `numbers` | `mountain-hike` | `basics` | main |
| 3 | `booleans` | `two-witnesses` | `basics` | main |
| 4 | `conditionals` | `ferry-toll` | `numbers`, `booleans` | main |
| 5 | `chars` | `cipher-wheel` | `conditionals` | main |
| 6 | `strings` | `travel-papers` | `chars` | main |
| 7 | `local-definitions` | `expedition-rations` | `conditionals` | main |
| 8 | `floats` | `steam-launch` | `local-definitions` | side |
| | **2. Functions** (Act 2: The Sleeping Griffin) | | | |
| 9 | `function-arguments` | `sleeping-griffin` | `local-definitions` | side |
| 10 | `higher-order-functions` | `potion-brewer` | `local-definitions` | main |
| 11 | `function-composition` | `lens-grinder` | `higher-order-functions` | main |
| | **3. Modeling data** (Act 3: The outer ruins) | | | |
| 12 | `pattern-matching` | `brass-peddler` | `strings`, `function-composition` | main |
| 13 | `tuples` | `star-chart` | `pattern-matching` | main |
| 14 | `enumerations` | `tide-gate` | `pattern-matching` | main |
| 15 | `structures` | `expedition-roster` | `tuples`, `enumerations` | main |
| 16 | `inductive-types` | `ruin-chambers` | `structures` | main |
| 17 | `namespaces` | `clockwork-scout` | `inductive-types` | main |
| 18 | `option` | `dungeon-delver` | `namespaces` | main |
| | **4. Lists, recursion and loops** (Act 4: Under the Ember Hills) | | | |
| 19 | `lists` | `clue-list` | `option` | main |
| 20 | `recursion` | `mine-carts` | `lists` | main |
| 21 | `tail-recursion` | `long-march` | `recursion` | side |
| 22 | `termination` | `bottomless-stair` | `recursion` | side |
| 23 | `list-functions` | `quartermaster` | `lists` | main |
| 24 | `loops` | `deep-dig` | `lists` | main |
| | **5. Collections** (Act 5: The lost camp) | | | |
| 25 | `arrays` | `crystal-niches` | `list-functions`, `loops` | main |
| 26 | `string-processing` | `captains-log` | `list-functions`, `loops` | main |
| 27 | `hash-maps` | `riddle-duels` | `arrays`, `string-processing` | side |
| 28 | `ordering` | `race-to-the-gate` | `hash-maps` | side |
| | **6. Types and abstraction** (Act 6: The Builders' archive) | | | |
| 29 | `generics` | `sealed-chests` | `list-functions` | main |
| 30 | `recursive-types` | `forking-tunnels` | `recursion`, `generics` | side |
| 31 | `type-classes` | `relic-keeper` | `generics` | main |
| 32 | `deriving` | `scroll-catalog` | `ordering`, `type-classes` | side |
| 33 | `operator-overloading` | `dead-reckoning` | `type-classes` | main |
| 34 | `coercions` | `foreign-coins` | `operator-overloading` | side |
| | **7. Errors and effects** (Act 7: The inner vault) | | | |
| 35 | `except` | `counting-house` | `generics` | main |
| 36 | `do-notation` | `archive-pass` | `string-processing`, `except` | main |
| 37 | `io` | `riddle-guardian` | `do-notation` | main |
| 38 | `io-errors` | `vault-door` | `io` | main |
| 39 | `monads` | `expedition-journal` | `type-classes`, `io-errors` | main |
| 40 | `state` | `relic-tags` | `monads` | side |
| 41 | `monad-transformers` | `golem-workshop` | `state` | side |
| | **8. Working with bits** (Act 8: The Brass Reckoner) | | | |
| 42 | `fixed-width-integers` | `brass-reckoner` | `tuples` | side |
| 43 | `bitwise-operations` | `prism-lock` | `fixed-width-integers` | side |
| | **9. Proofs and dependent types** (Act 9: The Arbiter's hall) | | | |
| 44 | `propositions` | `arbiters-door` | `recursion`, `monads` | main |
| 45 | `tactics` | `night-watch` | `propositions` | side |
| 46 | `dependent-types` | `seven-lanterns` | `arrays`, `propositions` | main |
| 47 | `subtypes` | `guardians-scale` | `dependent-types` | main |
| | **10. Extending the language** (Act 10: Epilogue) | | | |
| 48 | `notation` | `builders-numerals` | `operator-overloading`, `subtypes` | main |
| 49 | `macros` | `spell-book` | `notation` | main |
| | **11. More about types and recursion** (side chapters of Acts 4 to 7) | | | |
| 50 | `interacting-with-lean` | `signal-box` | `recursion` | side |
| 51 | `tree-maps` | `marker-stones` | `ordering` | side |
| 52 | `mutual-recursion` | `whispering-warren` | `recursive-types` | side |
| 53 | `inheritance` | `archive-wardens` | `type-classes` | side |
| 54 | `functors` | `faded-inscriptions` | `type-classes` | side |
| 55 | `applicatives` | `hoist-manifest` | `functors`, `monads` | side |
| 63 | `alternatives` | `wayfinder` | `applicatives` | side |
| 64 | `thunks` | `endless-scroll` | `recursive-types`, `termination` | side |
| | **12. Programs in the world** (side chapters of Act 7) | | | |
| 56 | `randomness` | `bone-dice` | `io` | side |
| 57 | `files` | `wax-tablets` | `arrays`, `io-errors` | side |
| 58 | `mutable-references` | `oil-cistern` | `io-errors` | side |
| 59 | `concurrency` | `search-party` | `io-errors` | side |
| 60 | `atomics-and-locks` | `many-hands` | `state`, `mutable-references`, `concurrency` | side |
| | **13. More bits** (side chapters of Acts 8 and 9) | | | |
| 61 | `byte-arrays` | `punched-tape` | `arrays`, `bitwise-operations` | side |
| 62 | `bit-vectors` | `lantern-signals` | `bitwise-operations`, `dependent-types` | side |

The table is in teaching order, and every concept comes after its prerequisites.
`bin/sort-concepts`, which the track's CI runs with `--check`, sorts `config.json` wave by wave instead, so `config.json` lists the concepts in a different order that is also valid.
The prerequisites in the table are the ones in `config.json`.
No prerequisite in the table is implied by another one, so the syllabus graph has no redundant edges.
The "Story" column says whether a chapter is on the main line of the story or a side chapter ("The story" above).
Section 8 unlocks early in the tree, after `tuples`, and its story is set there too, in a hidden room off the star hall; it is listed late because no concept of the first ten sections builds on it.
Sections 11 to 13 were added on 2026-12-21 ("Concepts added on 2026-12-21" below), and are listed last so that the numbers of the first 49 concepts stay as they were: each of their concepts unlocks as soon as its prerequisites are done, which for `interacting-with-lean` is right after `recursion`.
`alternatives` and `thunks` came later still and have the numbers 63 and 64 for the same reason, but they are listed in section 11.
No exercise slug collides with this track's practice exercises, or with the concept exercises of the reference tracks.

## How to read a brief

Each brief has the same parts.

- **Teaches**: what the concept covers, in `introduction.md` and `about.md` together, and what the exercise tests.
  The introduction holds the part that the exercise needs.
- **Exercise**: the chapter of the story, and its tasks, as written in the exercise.
- **Left to later concepts**: related ideas this concept does not cover, and the concept that does.
- **Not covered**: related ideas the syllabus deliberately leaves out, and why.
- **Lean 4.36 notes**: pitfalls checked against the toolchain, where there are any.

---

## 1. Foundations

### 1. `basics` — Basics (drafted)

- **Teaches:** `def` for values and functions, explicit parameter and return types, grouping parameters of the same type (`(a b : Nat)`), calling functions with space-separated arguments, `#eval` for exploring, line and block comments, the `namespace` wrapper of every exercise file.
- **Exercise:** `cartographers-ledger`. Ilva Quill is missing, and the student works out from her ledger what the strongbox should hold.
- **Left to later concepts:** `Nat` and `Int` details → `numbers`. Local names → `local-definitions`. Default and named arguments → `function-arguments`. Namespaces beyond the wrapper → `namespaces`. `#check` → `coercions` and `propositions`, which each explain it in one sentence where they first use it.
- **Left to a side concept:** `#print`, `#guard`, `dbg_trace` and panics → `interacting-with-lean`.
- **Not covered:** type inference details (the track always writes types).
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
  1. `isLongCrossing hours`: find long crossings.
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
  3. `passLine first last trade number`: build the pass line.
  4. `fitsOnSeal first last trade number`: check the length.
- **Left to later concepts:** splitting, trimming, character iteration, `toList`, parsing numbers → `string-processing`.
- **Not covered:** `String.Pos` and byte positions, raw string literals, `Substring`.
- **Lean 4.36 notes:** `String.get?`, `String.get` and `String.iter` are deprecated (build failure), and `String.trim`, `String.reverse` no longer exist.
  `drop`, `take`, and `trimAscii` return a `String.Slice`, so they wait until `string-processing`.

### 7. `local-definitions` — Local Definitions

- **Teaches:** `let x := e` (optionally with a type) to name intermediate values, several `let`s on their own lines, shadowing, helper functions defined after the body with `where`, the difference between a top-level `def` and a local name.
- **Exercise:** `expedition-rations`. Rations for the road inland come in crates of 8: how many to buy, what is left over, and what each traveler pays.
  1. `cratesToBuy travelers rationsEach`: buy enough crates.
  2. `spareRations travelers rationsEach`: count the spare rations.
  3. `supplyCost travelers rationsEach`: calculate the cost.
  4. `costPerTraveler travelers rationsEach`: share the cost.
- **Left to later concepts:** `let mut` → `loops`. Destructuring `let (a, b) := …` → `tuples`. Recursive helpers in `where` → `tail-recursion`.
- **Not covered:** `have` (only in `tactics`). `let rec` is in `tail-recursion`.

### 8. `floats` — Floating-Point Numbers

- **Teaches:** `Float` literals (`2.5`, `1e3`), arithmetic, `/` as true division, `Nat.toFloat` and `Int.toFloat`, `floor`, `ceil`, `round`, `sqrt`, converting back with `toUInt64` and `toNat`, why `0.1 + 0.2 == 0.3` is `false`.
- **Exercise:** `steam-launch`. A side chapter: while the mule train rests, the student does the reckoning for the steam launch Heron, whose skipper carried Ilva upriver: the coal a trip needs, its cost, the hours under way and the stops to take on coal.
  1. `coalNeeded km sacksPer100Km`: calculate the coal needed.
  2. `coalCost km sacksPer100Km pricePerSack`: calculate the cost of the coal.
  3. `travelHours km speed`: calculate the time under way.
  4. `coalingStops km bunkerSacks sacksPer100Km`: count the coaling stops.
- **Left to later concepts:** `UInt64` as a type → `fixed-width-integers`.
- **Not covered:** `Float32`, NaN and infinity, formatting with a chosen number of decimals, `OfScientific`.
- **Lean 4.36 notes:** `Float` prints with six decimals (`2.500000`).
  Test values must be exactly representable.

## 2. Functions

### 9. `function-arguments` — Default and Named Arguments

- **Teaches:** default values for parameters (`(shots : Nat := 1)`), leaving out defaulted arguments, passing arguments by name (`(shots := 2)`), named arguments in any order.
- **Exercise:** `sleeping-griffin`. A side chapter: at the Sleeping Griffin, the inn at the crossroads, everyone orders "the usual", and the student prices the suppers.
  1. `mealPrice ladles bread`: price a meal.
  2. `tablePrice meals ladles bread`: price a table.
  3. `withDiscount price percent`: apply a discount.
  4. `crewSupper crew`: price supper for a crew.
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
  The student remembers that Ilva's own lens case was empty, a clue for the ending.
  1. `polishAndTint`: combine two steps.
  2. `fullBench blank`: run the full bench.
  3. `customBench extra`: add a special step.
  4. `showsInk blank`: test the lens.
- **Left to later concepts:** `|>.method` → `list-functions` (for list functions in pipelines) and `namespaces` (for your own functions).
- **Not covered:** `>>=` (`monads`), point-free style as a goal in itself.

## 3. Modeling data

### 12. `pattern-matching` — Pattern Matching

- **Teaches:** `match e with | p => …`, literal patterns on `Nat`, `Int`, `Char`, `String` and `Bool`, wildcard `_`, variable patterns, alternatives (`| 1 | 2 => …`), `n + 1` patterns, matching several values at once (`match a, b with`), defining functions by equations (`def f : Nat → String | 0 => … | n + 1 => …`), exhaustiveness and the error for a missing case.
- **Exercise:** `brass-peddler`. A coin-fed brass automaton at the gate of the Hollow Observatory still sells supplies, and Sefa shows the student how it works.
  1. `wareName code`: name the ware.
  2. `shelfOf lever`: read the levers.
  3. `price shelf hasToken`: find the price.
  4. `changeMessage change`: report the change.
- **Left to later concepts:** tuple patterns → `tuples`. Constructor patterns → `enumerations` and `inductive-types`. List patterns → `lists`.
- **Not covered:** guards on match arms, because **Lean 4 has no match guards** (use `if` inside the arm). As-patterns (`n@…`), inaccessible patterns, `match h : e with`.

### 13. `tuples` — Tuples

- **Teaches:** pairs `(a, b)` and their type `α × β`, `.1`, `.2`, `.fst`, `.snd`, triples as nested pairs, destructuring with `let (x, y) := p`, tuple patterns in `match`, returning several values, naming a type with `abbrev` (and that `def` is the wrong tool for it).
- **Exercise:** `star-chart`. The first hall of the observatory has a star chart for a ceiling, and Ilva left a chalk mark on its floor grid.
  The stub names its types with `abbrev` (`Position`, `Star`).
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
  3. `canPass lantern hasToken`: decide who can pass.
  4. `duration lantern isStorm`: time each color.
  5. `cycleTime isStorm`: time a full cycle.
- **Left to later concepts:** constructors with data → `inductive-types`. What `deriving` does → `deriving`. `open` → `namespaces`.
- **Not covered:** `Fin`-based encodings, `toCtorIdx`.

### 15. `structures` — Structures

- **Teaches:** `structure` with named fields, building values with `{ x := 1, y := 2 }`, `Point.mk`, the anonymous constructor `⟨1, 2⟩`, field access `p.x`, functional update `{ p with x := 3 }`, default field values, `deriving Repr, BEq`, matching on structures.
- **Exercise:** `expedition-roster`. The expedition now has a crew, and the student keeps its roster: rank, stamina and coins.
  1. `Member`: define the roster entry.
  2. `enlist name`: enlist a member.
  3. `tire member amount`: have a hard day.
  4. `promote member`: promote a member.
  5. `buyTonic member`: buy a tonic.
- **Left to later concepts:** functions in the structure's namespace and dot calls like `c.levelUp` → `namespaces`. Type parameters → `generics`. Comparing and sorting → `ordering`.
- **Left to a side concept:** inheritance with `extends` → `inheritance`.
- **Not covered:** structure eta, `@[ext]`.

### 16. `inductive-types` — Inductive Types

- **Teaches:** constructors that carry values (`| square (side : Nat)`), several fields per constructor, building values, extracting data by matching, modeling "one of several shapes" (sum types), combining structures and inductives, enumerations and structures as special cases of `inductive` (`Bool`, the constructor `mk`, matching on a structure).
- **Exercise:** `ruin-chambers`. The student draws the floor plan of the outer ruins: rectangular halls, square cells and L-shaped galleries.
  1. `Chamber`: define the chambers.
  2. `area chamber`: calculate the area.
  3. `wallLength chamber`: calculate the wall length.
  4. `rescale chamber factor`: rescale a chamber.
  5. `largerChamber a b`: pick the larger chamber.
- **Left to later concepts:** types that contain themselves → `recursive-types`. Type parameters → `generics`.
- **Left to a side concept:** types that refer to each other, and types nested in a list → `mutual-recursion`.
- **Not covered:** indexed families, structural eta.

### 17. `namespaces` — Namespaces and Dot Notation

- **Teaches:** `namespace X … end X`, qualified names, `open X` and `open X in`, defining `def Robot.charge` to put a function in a type's namespace, calling it with dot notation (`r.charge`), `|>.charge` in pipelines, `private def`.
- **Exercise:** `clockwork-scout`. Brann's wind-up scout walks the passages that are too narrow for a person, on a spring that runs down.
  1. `Scout.wind scout`: wind the spring.
  2. `Direction.opposite direction`: turn around.
  3. `Scout.move scout direction`: move.
  4. `Scout.circlePillar scout`: circle a pillar.
- **Left to later concepts:** `Std` namespaces → `hash-maps`.
- **Not covered:** `section` and `variable`, `export`, `protected`, `_root_`.

### 18. `option` — Option

- **Teaches:** `Option α` as "maybe a value", `some x` and `none`, matching on options, `if let some x := o then … else …`, `getD`, `isSome`, `isNone`, `map`, `bind`, `<|>` (first value that is present).
- **Exercise:** `dungeon-delver`. The scout's map shows numbered rooms under the star hall; some hold Builders' gold, and some doors will not open.
  1. `treasureIn room`: find the treasure.
  2. `mapNote room`: write the map note.
  3. `goldOrZero room`: count the gold.
  4. `withCharm room`: use a lucky charm.
  5. `treasureBehind door`: open a door.
  6. `firstTreasure a b`: search two rooms.
- **Left to later concepts:** `Option` as a generic type → `generics`. Chaining with `do` → `do-notation`. Errors with a reason → `except`.
- **Left to a side concept:** `Option` as an `Alternative`, `failure` and `guard` → `alternatives`.
- **Not covered:** `get!` (panics, avoid), `Option.get` with a proof.

## 4. Lists, recursion and loops

### 19. `lists` — Lists

- **Teaches:** `[1, 2, 3]` and `List Nat`, `[]`, `::`, `++`, `length`, `isEmpty`, `head?`, `getLast?`, `xs[i]?`, `idxOf?`, `reverse`, `take`, `drop`, `contains`, `sum`, list patterns (`[]`, `[x]`, `x :: rest`).
- **Exercise:** `clue-list`. At the mouth of the mines under the Ember Hills, the crew keeps a list of the places that Ilva's journal names, and follows them in order.
  1. `addLead lead leads`: add a lead.
  2. `nextLead leads`: take the next lead.
  3. `describe leads`: sum up the list.
  4. `splitForParty leads partySize`: send a party ahead.
  5. `leadAt leads number`: read out a lead.
- **Left to later concepts:** writing recursive list functions → `recursion`. `map`, `filter`, folds → `list-functions`. Sorting → `ordering`.
- **Not covered:** `List.get` with a proof, `List.iota` and `List.enum` (removed), lazy lists.

### 20. `recursion` — Recursion

- **Teaches:** functions that call themselves, base cases, recursion on `Nat` with `n + 1` patterns and on lists with `x :: xs`, several base cases and several recursive calls (`fib`), recursion on two values at once, how Lean accepts a recursive function when an argument gets structurally smaller.
- **Exercise:** `mine-carts`. The Builders' mine railway still runs, and before the crew rides a train of ore carts into the hill, the student counts it, weighs it and looks for blasting powder.
  1. `cartCount train`: count the carts.
  2. `totalWeight train`: weigh the train.
  3. `hasHazard train`: look for blasting powder.
  4. `heaviest train`: find the heaviest cart.
  5. `addCarts count cart train`: couple more carts.
- **Left to later concepts:** accumulators → `tail-recursion`. When Lean cannot see the recursion ends → `termination`. Recursion over trees → `recursive-types`.
- **Left to a side concept:** functions that call each other → `mutual-recursion`. Finding a mistake in a recursive function → `interacting-with-lean`.
- **Not covered:** `Nat.rec` and recursors.

### 21. `tail-recursion` — Tail Recursion

- **Teaches:** threading an accumulator, a helper `go` defined with `where` or with `let rec`, why compiled tail calls do not grow the stack, reversing as a side effect of accumulating.
- **Exercise:** `long-march`. A side chapter: the tunnels under the Ember Hills take days to cross, and Tobin counts the paces walked each day on a brass tally.
  1. `totalPaces days`: count all paces.
  2. `bestDay days`: find the best day.
  3. `daysToGoal days goal`: reach a chamber.
  4. `longestStreak days goal`: find the longest streak.
- **Left to later concepts:** loops with `let mut` → `loops`. Folds → `list-functions`.
- **Not covered:** how the compiler implements tail calls, `@[specialize]`.

### 22. `termination` — Termination

- **Teaches:** why Lean requires every function to finish, that Lean often proves this itself (for example recursion on `n / 10`), reading a "failed to prove termination" error, `termination_by` to name the decreasing measure, `decreasing_by` with a hint, `partial def` as an escape hatch and what it costs (no reasoning about the function, the return type must be inhabited).
- **Exercise:** `bottomless-stair`. A side chapter: a number gate asks three riddles before it opens onto a stair of numbered landings, which nobody has proved to reach the floor from every landing.
  1. `digitSum n`: add the digits.
  2. `toBinary n`: write a number in binary.
  3. `gcd a b`: find the greatest common divisor.
  4. `highestLanding n`: find the highest landing.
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
  1. `costs supplies`: find what each supply has cost.
  2. `ranOut supplies`: find what ran out.
  3. `totalCost supplies`: count the cost of the week.
  4. `firstUnused supplies`: find the dead weight.
  5. `restockList supplies minimum`: write the restock list.
- **Left to later concepts:** `mergeSort` → `ordering`. Functions on any element type → `generics`. `mapM` → `do-notation`.
- **Not covered:** `List.enum` (removed, use `zipIdx`), `List.bind`/`flatMap`, laziness.

### 24. `loops` — Loops

- **Teaches:** imperative-style code in pure functions with `Id.run do`, `let mut` and reassignment with `:=`, `for x in xs do`, ranges `0...n` and `1...=n`, `while`, `break`, `continue`, early `return`, `if` without `else` inside `do`.
  The text stresses that values are still immutable: `let mut` only rebinds a local name.
- **Exercise:** `deep-dig`. A rockfall blocks the passage, and the crew digs through it: the student reads the dig log, plans the shifts, and works out when Brann's winch can lift the last slab.
  1. `firstWeekDug log`: add up the first week.
  2. `daysToLift start increase goal`: wait for the winch.
  3. `firstGoodDay log threshold`: find the first good day.
  4. `digPlan start shifts`: plan the shifts.
- **Left to later concepts:** `do` with `Option`, `Except` and `IO` → `do-notation` and `io`. What `Id` is → `monads`.
- **Not covered:** `repeat`, nested-action rules in detail, `ForIn` instances for custom types.
- **Lean 4.36 notes:** `0...5`, `1...=5`, and `[0:5]` all work in `for`.
  The reference manual documents the `...` family, so the track uses it.

## 5. Collections

### 25. `arrays` — Arrays

- **Teaches:** `#[1, 2, 3]` and `Array Nat`, `size`, `xs[i]?`, `xs[i]!` (and that it panics), `push`, `pop`, `set!`, `modify`, `map`, `foldl`, `toList`, `List.toArray`, looping over arrays, when to prefer `Array` (fast indexing, in-place updates when not shared) over `List`.
- **Exercise:** `crystal-niches`. Behind the rockfall, a gallery is lit by crystals that stand in a row of niches, and the student keeps track of which niches are full.
  1. `nicheAt row i`: look into a niche.
  2. `fill row i`: fill a niche.
  3. `emptyNiches row`: count the empty niches.
  4. `bestEmptyNiche row`: find the best niche.
- **Left to later concepts:** indexing with a proof (`xs[i]` with `h : i < xs.size`) → `dependent-types`. Sorting → `ordering`. `Vector` → `dependent-types`.
- **Left to a side concept:** `ByteArray` → `byte-arrays`.
- **Not covered:** `Array.get?` (gone), `Subarray`, `FloatArray`, performance internals.
- **Lean 4.36 notes:** `Array.set` needs a proof, so the track uses `set!` until `dependent-types`.

### 26. `string-processing` — String Processing

- **Teaches:** `for c in s do`, `toList` and `String.ofList`, `any`, `all`, `map`, `foldl` on strings, `splitOn`, `intercalate`, `String.join`, `replace`, `toNat?` and `toInt?`, slices: `trimAscii`, `drop` and `take` return a `String.Slice`, and `.copy` turns it back into a `String`.
- **Exercise:** `captains-log`. Beyond the rockfall lies the abandoned camp of the Gilded Compass, and in it Captain Varro's log, written in a hurried and messy hand.
  Beside the log lies a rubbing of a bronze plate of Builders' numerals, a clue for `arbiters-door`.
  1. `kind entry`: read the kind.
  2. `note entry`: read the note.
  3. `amount entry`: read the amount.
  4. `reformat entry`: tidy the entry.
  5. `hideNumbers entry`: hide the numbers.
- **Left to later concepts:** reading lines from input → `io`.
- **Not covered:** `String.Pos`, `String.split` with iterators (mentioned only), regular expressions, Unicode normalization.
- **Lean 4.36 notes:** `String.mk` is deprecated, use `String.ofList`.
  `String.split` returns an iterator of slices, so the exercise uses `splitOn`.

### 27. `hash-maps` — Hash Maps

- **Teaches:** `import Std.Data.HashMap`, `Std.HashMap String Nat`, the empty map `{}`, `insert`, `m[k]?`, `getD`, `contains`, `erase`, `alter`, `modify`, `fold`, `toList`, `ofList`, `size`, and `Std.HashSet` briefly.
- **Exercise:** `riddle-duels`. A side chapter: Varro's crew returns to its camp, and since the guild forbids blades below ground, the two crews settle their dispute with riddle duels, of which the student keeps the tally.
  1. `addDuelist tally name`: add a duelist.
  2. `tallyLine tally name`: read out a score.
  3. `recordDuel tally challenger defender challengerRiddles defenderRiddles`: record a duel.
  4. `totalPoints tally`: count all points.
- **Left to later concepts:** using your own type as a key (`Hashable`) → `deriving`.
- **Left to a side concept:** maps that keep their keys in order → `tree-maps`.
- **Not covered:** `Std.DHashMap`, hashing internals, iteration order (unspecified).
- **Lean 4.36 notes:** there is no `HashMap.empty`; use `{}`, `∅` or `ofList`.

### 28. `ordering` — Ordering

- **Teaches:** `compare` and the `Ordering` type (`.lt`, `.eq`, `.gt`), `max` and `min`, `Ordering.then` for tie-breaks, `List.mergeSort` with the default order and with a custom comparison, `Array.qsort`, sorting by a field.
- **Exercise:** `race-to-the-gate`. A side chapter that ends the episode of `riddle-duels`: the duels end level, so the crews race, one runner at a time through the tunnels to the inner gate of the mines, and the student ranks the runners.
  1. `compareRunners a b`: compare two runners.
  2. `podium times`: find the three best times.
  3. `rankRunners runners`: rank the runners.
  4. `place runners name`: find a runner's place.
- **Left to later concepts:** `deriving Ord` for your own types → `deriving`.
- **Left to a side concept:** `Std.TreeMap` and `Std.TreeSet` → `tree-maps`.
- **Not covered:** `LT`/`LE` instances from scratch, stability guarantees beyond "`mergeSort` is stable".

## 6. Types and abstraction

### 29. `generics` — Generics

- **Teaches:** reading types like `List α → Option α`, explicit type parameters `(α : Type)`, implicit parameters `{α : Type}`, automatically bound type variables, writing polymorphic functions, `structure Pair (α β : Type)` and `inductive Box (α : Type)`, `id` as the simplest example.
- **Exercise:** `sealed-chests`. Behind the inner gate of the mines lies the Builders' archive, whose numbered chests hold whatever was put in them: lenses, charts, coins.
  1. `store chest item`: store an item.
  2. `swapContents a b`: swap the contents of two chests.
  3. `mapChest f chest`: change what is inside.
  4. `takeOut chest`: take an item out.
- **Left to later concepts:** constraints such as "`α` can be printed" → `type-classes`.
- **Not covered:** universe levels (`Type u`), `Sort`, explicit `@` application.

### 30. `recursive-types` — Recursive Types

- **Teaches:** inductive types that refer to themselves, a binary `Tree α` with `leaf` and `node`, recursion over trees, an expression tree with an evaluator, `Nat` and `List` as recursive types of the library, and the constructors behind `0`, `n + 1`, `[]` and `x :: rest`.
- **Exercise:** `forking-tunnels`. A side chapter: under the archive, a cave forks in two again and again, and every chamber has a Builders' lamp with some hours of oil left.
  1. `Cave`: draw the cave.
  2. `chamberCount cave`: count the chambers.
  3. `depth cave`: measure the depth.
  4. `totalOil cave`: add up the oil.
  5. `route cave`: plan the route.
  6. `refill hours cave`: refill the lamps.
- **Left to later concepts:** proofs by induction over such types → `tactics`.
- **Left to a side concept:** nested and mutual inductive types → `mutual-recursion`.
- **Not covered:** indexed families.

### 31. `type-classes` — Type Classes

- **Teaches:** a class as an interface for many types, `class Describe (α : Type) where describe : α → String`, `instance : Describe Dog where …`, calling class methods, constrained functions with `[Describe α]`, how standard operations like `toString` and `==` are classes, why a type named with `abbrev` keeps the instances of the type behind it and one named with `def` does not.
- **Exercise:** `relic-keeper`. The archive is full of working relics, lanterns and chimes, which all draw on the same store of sparks, and the student keeps account of them.
  1. `instance : Relic Lantern`: account for a lantern.
  2. `instance : Relic Chime`: account for a chime.
  3. `totalDraw relics`: add up the draw.
  4. `statusLine relic`: write a status line.
  5. `mostDraw relics`: find the relic that draws the most.
- **Left to later concepts:** standard classes and `deriving` → `deriving`. Arithmetic classes → `operator-overloading`. `Monad` → `monads`.
- **Left to a side concept:** default methods and class inheritance with `extends` → `inheritance`. `Functor` → `functors`.
- **Not covered:** instance priorities, `outParam`.

### 32. `deriving` — Deriving

- **Teaches:** what `Repr`, `BEq`, `DecidableEq`, `Hashable`, `Ord` and `Inhabited` provide, deriving them, writing a `ToString` instance by hand (it cannot be derived), deriving versus hand-written instances (for example case-insensitive equality), using your own type as a `HashMap` key.
- **Exercise:** `scroll-catalog`. A side chapter: Sefa has waited half her life for the scrolls of the Builders' archive, and the student helps her catalogue them.
  1. a `deriving` clause for `Scroll`: make scrolls comparable.
  2. `instance : ToString Scroll`: show a scroll.
  3. `catalog scrolls`: write the catalog.
  4. `sameScroll a b`: spot the same text.
  5. `mostCopies scrolls`: find the most copied scroll.
- **Left to later concepts:** —
- **Not covered:** `LawfulBEq`, `Nonempty`, `SizeOf`, deriving handlers, `ToJson`.
- **Lean 4.36 notes:** verified: core derives `Repr`, `BEq`, `DecidableEq`, `Hashable`, `Ord`, `Inhabited`, `Nonempty`; `deriving ToString` is an error.
  `<` on a type that derives `Ord` needs `instance : LT T := ltOfOrd`.

### 33. `operator-overloading` — Operator Overloading

- **Teaches:** `Add`, `Sub`, `Mul`, `Neg`, `HMul` for mixing types (vector times number), `OfNat` so that literals like `0` work for your type, which class each operator uses.
- **Exercise:** `dead-reckoning`. The stacks of the archive are a maze on a grid floor, and the only way to keep track of a position is dead reckoning with vectors.
  1. `instance : OfNat Vec2 0`: write the starting point as `0`.
  2. `instance : Add Vec2` and `instance : Sub Vec2`: add and subtract vectors.
  3. `instance : Neg Vec2`: turn a vector around.
  4. `instance : HMul Nat Vec2 Vec2`: repeat a stride.
  5. `course start stride strides`: plot a course.
  6. `distance a b`: measure a distance.
- **Left to later concepts:** custom operator symbols → `notation`.
- **Not covered:** `HAdd` versus `Add` beyond one paragraph, `OfScientific`, default instances.

### 34. `coercions` — Coercions

- **Teaches:** where Lean inserts conversions automatically (`Nat` to `Int`), the `↑` arrow, `Coe` instances for your own types, when a coercion does not fire and an explicit conversion is needed.
- **Exercise:** `foreign-coins`. A side chapter: the expedition keeps an account with the guild in coppers, and has found a jar of Builders' coins: suns, moons, stars and grains.
  1. `instance : Coe Coins Coppers`: count the coins.
  2. `balanceAfter balance earned spent`: update the balance.
  3. `canAfford jar price`: check a purchase.
  4. `debt balance`: work out the debt.
- **Left to later concepts:** —
- **Not covered:** `CoeFun`, `CoeSort`, coercion chains, `Int.toNat` versus `Int.natAbs` beyond a note.

## 7. Errors and effects

### 35. `except` — Except

- **Teaches:** `Except ε α`, `.ok` and `.error`, matching on results, error types as enumerations, `toOption`, when to use `Option` and when to use `Except`.
- **Exercise:** `counting-house`. A side door of the archive opens on the Builders' counting house, where a stone teller still keeps the accounts, pays out in tens, and says exactly why it refuses.
  1. `WithdrawError`: list the refusals.
  2. `checkAmount amount`: check the amount.
  3. `withdraw balance amount`: draw on the account.
  4. `describe result`: hear the answer.
  5. `withdrawOrKeep balance amount`: keep the balance on a refusal.
- **Left to later concepts:** chaining failures with `do` → `do-notation`. Exceptions in `IO` → `io-errors`.
- **Not covered:** `ExceptT` (→ `monad-transformers`), `MonadExcept`.

### 36. `do-notation` — Do Notation

- **Teaches:** `do` blocks for `Option` and `Except`, `let x ← e`, nested actions `(← e)`, `return` and `pure`, `throw` in `Except`, stopping at the first `none` or error, `try … catch` in `Except`, `List.mapM`, `for` loops inside these blocks.
- **Exercise:** `archive-pass`. A stone clerk guards the stair to the inner vault, and checks the pass of every visitor field by field.
  1. `validateAge input`: check the age.
  2. `validateName input`: check the name.
  3. `validatePass name age mark`: check the whole pass.
  4. `validateAll passes`: check the whole crew.
- **Left to later concepts:** what makes `do` work for many types → `monads`. `IO` → `io`.
- **Left to a side concept:** `guard` and `Alternative` → `alternatives`.
- **Not covered:** `MonadExcept` in general.

### 37. `io` — Input and Output

- **Teaches:** `IO α` as a description of an action, `main : IO Unit`, `IO.println` and `IO.print`, reading a line with `(← IO.getStdin).getLine`, trimming and parsing input, loops in `IO`, keeping logic in pure functions and doing IO at the edges.
- **Exercise:** `riddle-guardian`. A guardian of brass and stone blocks the stair, asks its riddles aloud, and keeps count of the right answers.
  1. `ask number riddle`: ask a riddle.
  2. `readAnswer`: hear an answer.
  3. `checkAnswer expected answer`: check an answer.
  4. `runTrial riddles`: run the trial.
  Tests capture standard output and provide standard input.
- **Left to later concepts:** failures in `IO` → `io-errors`.
- **Left to side concepts:** random numbers → `randomness`. Files → `files`. `IO.mkRef` → `mutable-references`. Tasks → `concurrency`.
- **Not covered:** processes, time, `ST`.
- **Lean 4.36 notes:** there is no `IO.readLine`.

### 38. `io-errors` — Errors in IO

- **Teaches:** `throw (IO.userError "…")`, `try … catch e => …`, `finally`, turning an `Except` into an `IO` error with `IO.ofExcept`, choosing between `Except` values and `IO` exceptions.
- **Exercise:** `vault-door`. The door of the inner vault opens with a four-digit code, and after three wrong codes it locks for good.
  1. `checkCode secret code`: check a code.
  2. `openVault secret code`: open the vault.
  3. `attempt secret codes`: try several codes.
  4. `validateCode input`: validate a code.
  5. `enterCode secret`: use the studs.
- **Left to later concepts:** combining errors with state → `monad-transformers`.
- **Not covered:** `EIO`, `IO.Error` constructors, `MonadExcept`.

### 39. `monads` — Monads

- **Teaches:** that `Option`, `Except`, `IO` and `Id` share `pure` and `bind`, `>>=`, the `Monad` class, `Functor` and `<$>`, writing a `Monad` instance for a small custom type so that `do` works with it.
- **Exercise:** `expedition-journal`. From here on, every step of the expedition writes its own line in the journal, up to the check before the descent in the Builders' hoist.
  1. `Logged.pure x`, `Logged.bind m f` and `instance : Monad Logged`: make `Logged` a monad.
  2. `logStep message`: write a line.
  3. `descentCheck rope load limit`: check the hoist.
- **Left to later concepts:** `StateM` → `state`. Stacking monads → `monad-transformers`.
- **Left to a side concept:** `Applicative`, `<*>` and `Seq` → `applicatives`.
- **Not covered:** monad laws, `LawfulMonad`.

### 40. `state` — State

- **Teaches:** `StateM σ α`, `get`, `set`, `modify`, `getModify`, `run` and `run'`, loops and `mapM` inside `StateM`.
- **Exercise:** `relic-tags`. A side chapter: every find from the vault gets a tag from Sefa's numbering stamp, which moves on by one each time it is used.
  1. `nextTag`: stamp a tag.
  2. `issueTags count`: stamp several tags.
  3. `labelFinds names`: label the finds.
  4. `runDay start names`: run a day.
- **Left to later concepts:** state with errors → `monad-transformers`.
- **Left to a side concept:** `IO.Ref` → `mutable-references`. State behind a lock → `atomics-and-locks`.
- **Not covered:** `ST`, `MonadState` classes.

### 41. `monad-transformers` — Monad Transformers

- **Teaches:** combining effects with `ExceptT ε (StateM σ)` and `StateT σ IO`, `ReaderT` for configuration, running each layer (`.run`), automatic lifting of `get` and `throw` through layers.
- **Exercise:** `golem-workshop`. A side chapter: one door of the vault is a slab that no crew could lift, and beside it is a workshop where the Builders assembled golems from heads, arms and wheels.
  1. `takePart part`: take a part.
  2. `buildGolem model`: build a golem.
  3. `buildAll models stock`: build all the golems.
- **Left to later concepts:** —
- **Not covered:** `MonadLift` instances by hand, `liftM`, transformer laws.

## 8. Working with bits

### 42. `fixed-width-integers` — Fixed-Width Integers

- **Teaches:** `UInt8`, `UInt16`, `UInt32`, `UInt64` and the signed `Int8` to `Int64`, wrap-around arithmetic, hex and binary literals (`0xFF`, `0b101`), `toNat`, `Nat.toUInt8` (which wraps), when to use them.
- **Exercise:** `brass-reckoner`. A side chapter: in a hidden room off the star hall stands a reckoning machine of brass, with Ilva's notes pinned to it, and every one of its dials counts to 255 and wraps around.
  1. `increment r`: advance a dial.
  2. `addWithCarry a b`: add with a carry.
  3. `toSigned r`: read a signed value.
  4. `drawer high low`: find a drawer.
  5. `countdown reading ticks`: run the countdown.
- **Left to later concepts:** bit operations → `bitwise-operations`.
- **Left to side concepts:** `ByteArray` → `byte-arrays`. `BitVec` → `bit-vectors`.
- **Not covered:** `USize`.

### 43. `bitwise-operations` — Bitwise Operations

- **Teaches:** `&&&`, `|||`, `^^^`, `~~~`, `<<<`, `>>>`, masks, `testBit`.
- **Exercise:** `prism-lock`. A side chapter that follows `brass-reckoner`: the reckoner drives a lock of three colored lights, red, green and blue, and stores each color of the lock packed into one number.
  1. `pack r g b`: pack a color.
  2. `red color`, `green color` and `blue color`: read the channels.
  3. `invert color`: invert a color.
  4. `blend a b`: blend two colors.
- **Left to a side concept:** `BitVec` → `bit-vectors`.
- **Not covered:** `bv_decide`.

## 9. Proofs and dependent types

### 44. `propositions` — Propositions and Proofs

- **Teaches:** `Prop` (statements) versus `Bool` (values), `=`, `∧`, `∨`, `¬`, `→` in statements, `theorem` and `example`, proofs by `rfl` and `by decide`, `axiom` for facts taken as given, using a proof of `p → q` or `∀ x, …` by applying it, `decide` turning a decidable statement into a `Bool`, why `if x < 5` works (the condition is a decidable proposition), `=` against `==` (`DecidableEq`, and a hand-written `BEq` that is `true` for values that are not the same).
- **Exercise:** `arbiters-door`. Below the inner vault, the door of the Arbiter opens only to proved claims: the student reads the numerals on its plate, then proves from the expedition's known facts (axioms) who went through the door.
  1. `first_numeral : numeral 1 4 4 = 144`: read the first numeral.
  2. `two_numerals : numeral 0 8 1 = 81 ∧ numeral 2 2 5 = 225`: read two more.
  3. `doubtful_numeral : numeral 0 3 6 = 63 ∨ numeral 0 3 6 = 36`: settle a doubtful reading.
  4. `plate_nines : ∀ n ∈ plate, n % 9 = 0`: find the pattern.
  5. `allNines numbers`: check any plate.
  6. `varro_entered : Entered .varro` and `ilva_entered : Entered .ilva`: follow two trails.
  7. `lensBearer` and `lensBearer_entered : HasLens lensBearer ∧ Entered lensBearer`: answer the Arbiter.
- **Left to later concepts:** statements about all numbers, and proofs of `→` and `¬` → `tactics`.
- **Not covered:** `Classical`, `propext`, universes, `Sort`.

### 45. `tactics` — Tactics

- **Teaches:** `by` blocks and reading the goal, `intro`, `exact` (also with a fact applied to arguments), `constructor`, `simp`, `unfold`, `omega`, `cases`, and simple `induction` on `Nat` and `List`.
- **Exercise:** `night-watch`. A side chapter: the rope of the hoist was cut during the night, and Tobin holds an inquest in which every step, from the watch list to the name of the saboteur, has to be proved.
  The facts of the night are axioms, so nothing can be computed, and each task is built around one tactic.
  1. `watch_chance (c : Crew) : OnWatch c → HadChance c`: find who had the chance (`intro`, `exact`).
  2. `brann_suspect : HadChance .brann ∧ HadCutters .brann`: name a suspect (`constructor`).
  3. `alibi_or_watch (c : Crew) : Asleep c ∨ OnWatch c`: hear the alibis (`cases`).
  4. `candle (hours : Nat) : burned hours = 7 → hours = 3`: read the candle (`unfold`, `omega`).
  5. `corridor_lit (n : Nat) : Lit n`: rule out a stranger (`induction`).
  6. `saboteur` and `saboteur_cut : CutRope saboteur`: close the inquest, by naming the saboteur and proving the charge.
- **Left to later concepts:** —
- **Not covered:** `rw` chains, `calc`, `grind`, `mvcgen`, writing `@[simp]` lemmas, `conv`.

### 46. `dependent-types` — Dependent Types

- **Teaches:** types that mention values, `Fin n` (a number guaranteed to be below `n`), `Vector α n` and `#v[…]` (length in the type), proof-carrying array access with `if h : i < xs.size then xs[i] else …`, functions that take a proof argument.
- **Exercise:** `seven-lanterns`. Around the Arbiter stands a ring of exactly seven lanterns, and visitors have left offerings at each of them for centuries.
  1. `lanternName lantern`: name a lantern.
  2. `nextLantern lantern`: walk to the next lantern.
  3. `addOffering ring lantern offering`: leave an offering.
  4. `toLantern n`: read a lantern number.
- **Left to later concepts:** values with attached facts → `subtypes`.
- **Not covered:** Σ- and Π-types by name, indexed inductive families, `Array.set` proofs beyond one example.

### 47. `subtypes` — Subtypes

- **Teaches:** `{ x : Nat // x > 0 }`, building values with `⟨n, by decide⟩`, `.val` and `.property`, "smart constructors" that return `Option` after checking a condition.
- **Exercise:** `guardians-scale`. The last bridge bears no more than 130 stone, and its guardian weighs every traveler on a scale whose readings carry the proof that the bridge will hold.
  1. `mkLoad n`: weigh a traveler.
  2. `isHeavy load`: spot a heavy load.
  3. `addStone load`: add a stone.
  4. `sendAlone travelers`: send the heavy ones alone.
  5. `toll load`: pay the toll.
- **Not covered:** `Subtype.mk` details, quotients, coercions from subtypes.

## 10. Extending the language

### 48. `notation` — Notation

- **Teaches:** `infixl`, `infixr`, `prefix`, `postfix` and `notation`, precedence numbers (`+` is 65, `*` is 70), giving a function an operator symbol.
- **Exercise:** `builders-numerals`. On the far side of the bridge, Ilva Quill teaches the student to write numbers the way the Builders did, with coils, heels and strokes.
  1. a notation `⟪c, h, s⟫`, and the operators `⊞`, `⊠` and `♮`: write glyphs and their operators.
  2. `merge a b`: combine glyphs.
  3. `times n g`: repeat glyphs.
  4. `normalize g`: tidy up.
- **Left to later concepts:** syntax with rules → `macros`.
- **Not covered:** `declare_syntax_cat` (mentioned in `macros`), unexpanders, `@[app_unexpander]`.

### 49. `macros` — Macros

- **Teaches:** `macro` rules that turn syntax into other syntax, quotations `` `(…) `` and antiquotations `$x`, `syntax` plus `macro_rules`, repetitions `$xs,*`, recursive expansions.
- **Exercise:** `spell-book`. The Arbiter obeys phrases of command, which the Builders called spells, and the student turns Ilva's book of them into a small language.
  1. `twice! s`: double a spell.
  2. `chant[s₁, s₂, …]`: chant several spells.
  3. `repeat! n s`: repeat a spell.
  4. `unless! c then a else b`: hold a spell back.

  The stub holds a placeholder macro for the spells of tasks 2 to 4, and the test file turns the compile-time error of task 3 into a value with its own `expansionError!` macro.
- **Not covered:** elaborators (`elab`), `MetaM`, `TermElabM`, custom tactics, because they need `import Lean`, which the runner does not allow.
  Hygiene is mentioned but not explained.
- **Lean 4.36 notes:** verified: `macro`, `syntax`, `macro_rules`, `declare_syntax_cat`, `notation`, `infixl` and `Lean.Macro.throwError` all work without `import Lean`.

## 11. More about types and recursion

The chapters of sections 11 to 13 are side chapters, added on 2026-12-21.
Each brief says where in the story its chapter is set.

### 50. `interacting-with-lean` — Interacting with Lean

- **Teaches:** asking Lean about a program while writing it: `#eval` on small pieces, `#check` for a type and for the order of parameters, `#print` for a definition, `#guard` as a check that stays in the file, `dbg_trace` to watch a function run, what a panic is, how to read its message, and `panic!`.
- **Exercise:** `signal-box`. Set at the mine railway of `mine-carts`: a signal box weighs a train before it lets it onto a bridge, and Brann's copy of its rules has four mistakes.
  The stub is a complete program without `sorry`, and every task repairs one function.
  1. `trainWeight carts`: weigh the train.
  2. `cartLabels carts`: number the carts.
  3. `lampWeight carts`: find the tail lamp.
  4. `signal limit carts`: set the signal.
- **Left to later concepts:** `example` and proofs as tests → `propositions`.
- **Not covered:** `#reduce`, `#synth`, `#guard_msgs`, `#check_failure`, `assert!`, the language server and the infoview (no exercise can test them).
- **Lean 4.36 notes:** `#eval`, `#check`, `#print`, `#guard` and `dbg_trace` work without the `Lean` library.
  A panic does not stop a compiled program: it prints a message and goes on with the default value, so the expected value of the panicking case in task 3 is not that default.

### 51. `tree-maps` — Tree Maps

- **Teaches:** `Std.TreeMap`, a map that keeps its keys in order: building one, `insert`, `[k]?` and `getD`, `contains`, `erase`, `toList` and `keys` in key order, the smallest and largest key (`minKey?`, `maxKey?`), the nearest key below or above (`getEntryLE?`, `getEntryGE?`), `Std.TreeSet`, and when to choose a tree map over a hash map.
- **Exercise:** `marker-stones`. Follows `race-to-the-gate`: the course of the race is put on record, as a map from the distance of each marker stone to the name carved on it.
  1. `addStone stones paces name`: record a stone.
  2. `route stones`: write out the route.
  3. `lastPassed stones paces`: find the last stone.
  4. `longestStretch stones`: find the longest stretch.
  5. `carvedNames stones`: list the names.
- **Not covered:** a custom order for the keys, `Std.DTreeMap`, `Std.ExtTreeMap` and the `Raw` variants.

### 52. `mutual-recursion` — Mutual Recursion

- **Teaches:** functions that call each other in a `mutual` block, types that refer to each other in a `mutual` block, a type that holds a list of itself (a nested type), and recursion over such types with `map`, `flatMap`, folds and loops.
- **Exercise:** `whispering-warren`. Set below the cave of `forking-tunnels`: a warren where a chamber has any number of passages, and every passage has a length.
  1. `Chamber` and `Passage`: draw the warren.
  2. `call n` and `echo n`: listen to the echoes.
  3. `chamberCount chamber`: count the chambers.
  4. `farthest chamber`: measure the longest way.
  5. `deadEnds chamber`: find the dead ends.
- **Left to later concepts:** —
- **Not covered:** `termination_by` for mutual functions, mutual recursion between a function and a theorem, indexed families.
- **Lean 4.36 notes:** Lean accepts structural recursion through `List.map`, `flatMap`, `foldl` and `for` loops over the list of a nested type without help.

### 53. `inheritance` — Inheritance

- **Teaches:** `structure … extends …`, the fields and the `toParent` projection that the child gets, using a child where the parent's functions are wanted, default values of fields, `class … extends …`, default methods and overriding them, and that a function that asks for the child class may use the methods of the parent.
- **Exercise:** `archive-wardens`. Set in the archive of `relic-keeper`: the brass automata that keep the archive are all built on one frame, and each kind adds parts of its own.
  1. `Sweeper` and `Sentry`: build the wardens.
  2. `Sentry.reinforce sentry`: reinforce a sentry.
  3. `lighter sweeper sentry`: find the lighter frame.
  4. `instance : Warden Sweeper`: put the sweepers to work.
  5. `instance : Guard Sentry`: post the sentries.
  6. `rollCall guards minimum`: call the roll.
- **Not covered:** structures with several parents, instance priorities, `outParam`.

### 54. `functors` — Functors

- **Teaches:** the `Functor` class, `map`, `<$>` and `<&>`, the functors that the student already knows (`List`, `Option`), why `Functor` is a class of `Type → Type`, writing an instance for a structure and for an inductive type, what `map` must keep (the two rules, in words), functions that work for every functor with `[Functor f]`, and a functor inside a functor.
- **Exercise:** `faded-inscriptions`. Set in the archive of `sealed-chests` and `relic-keeper`: Sefa reads the inscriptions of a shelf, and each reading is clear, faded or lost.
  1. `instance : Functor Shelf`: map over a shelf.
  2. `instance : Functor Reading`: map over a reading.
  3. `fairCopy texts`: make a fair copy.
  4. `withShelfMark shelf`: mark the items.
  5. `runeCounts shelf`: count the runes.
- **Left to later concepts:** `<*>` → `applicatives`.
- **Not covered:** `Functor.mapConst`, `LawfulFunctor` and proofs of the rules.

### 55. `applicatives` — Applicative Functors

- **Teaches:** combining independent computations with `<*>` and `pure`, `f <$> a <*> b`, the `Applicative` class and `seq`, what an applicative can do that a monad cannot (go on after a failure and gather every error), an applicative that is not a monad, and `List.mapA`.
- **Exercise:** `hoist-manifest`. Set at the hoist of `expedition-journal`: the tallyman of the hoist reads a whole manifest, and names every fault in it at once.
  1. `sharedLoad first second`: share the cage.
  2. `instance : Applicative Checked`: teach the tallyman.
  3. `checkManifest rider load lamps`: check a manifest.
  4. `checkCrew entries`: check the crew.
- **Left to a side concept:** `Alternative`, `<|>`, `failure` and `guard` → `alternatives`.
- **Not covered:** `<*` and `*>`, `LawfulApplicative`.
- **Lean 4.36 notes:** the second argument of `seq` is a function from `Unit`.
  `List` has no `Applicative` instance, and there is no `List.traverse`: the function is `List.mapA`.

### 63. `alternatives` — Alternatives

- **Teaches:** trying one computation after another with `<|>` ("or else") for `Option`, `Except` and `IO`, that the right side is only computed when the left one fails, `failure` as the try that always fails, `guard` as a requirement in a `do` block, the `Alternative` class and `orElse`, writing an instance for a type that keeps something of a failed try, functions that work for every alternative (`optional`, read from its definition), and `<*>` and `<|>` side by side as "and" and "or".
- **Exercise:** `wayfinder`. Starts at the foot of the hoist of `expedition-journal` and `hoist-manifest`: three ways lead further down, and the wayfinder of the Builders tries one after the other, and says what blocks each of them when none is clear.
  1. `tally mark`: read a tally.
  2. `readMark names mark`: read a waymark.
  3. `instance : Alternative Way`: teach the wayfinder.
  4. `wayDown water load rope`: find a way down.
  5. `firstOf tries`: try everything.
- **Not covered:** `List.firstM` (it would make task 5 a single call), `OptionT`, parsers.
- **Lean 4.36 notes:** without the `Lean` library, `Option` is the only `Alternative` among the plain types that the syllabus teaches: `List` has no instance, and `Except` and `IO` have `<|>` through `OrElse`, but no `failure`, so `guard` does not work in them.
  The second argument of `orElse` is a function from `Unit`.
  `<$>` binds tighter than `<|>`.

### 64. `thunks` — Thunks

- **Teaches:** that Lean computes the arguments of a function before the call, a function from `Unit` as a computation that is set aside, `Thunk` with `Thunk.mk` and `get`, that a thunk is computed once at most, the coercion that wraps an expression where a thunk is expected (and that an expression with an operator needs its type first), a thunk in a constructor as the way to data that is built on demand, reading such a value step by step, and endless values with `partial` and `deriving Nonempty`.
  `about.md` adds how often a function and a thunk run, `Unit → α` against `Thunk α`, the laziness of `if`, `&&`, `||`, `getD` and `<|>`, `Thunk.pure`, `map` and `bind`, sharing and memory, a `let` that computes too early, and other ways to an endless sequence.
- **Exercise:** `endless-scroll`. Set in a niche of the archive of `sealed-chests`: a drum of the Builders prints a strip of numbers that is only worked out as far as someone turns the crank.
  1. `showing scroll reckon`: read what shows.
  2. `lineAfter turns scroll`: turn the crank.
  3. `pegged pegs`: set the pegs (the stub marks it `partial`).
  4. `summed first second`: couple two drums.
  5. `cranksUntil limit scroll`: wait for a large number.
- **Left to later concepts:** —
- **Not covered:** defining the lazy type (`Scroll` is given), a generic lazy list with `iterate`, `repeat`, `map` and `filter` (kept for a practice exercise), `Std.Iter`.
- **Lean 4.36 notes:** `partial` comes from `termination`, a prerequisite, and the `deriving` clause is known since `enumerations`; `Nonempty` is new here, and the introduction explains it in two sentences, so the concept `deriving` is not a prerequisite.
  `partial` needs `deriving Nonempty` (or `Inhabited`) on the type.
  Lean accepts recursion through `rest.get` as structural, so only the endless producer needs `partial`.
  The coercion to `Thunk` fails on an expression with an operator (`10 * 10`) unless its type is given.
  The compiler merges identical calls in one expression and extracts closed terms, so a trace only shows that a function runs again when the work depends on a parameter and the calls are in a loop.
  An eager wrong solution of `pegged` or `summed` ends with "deep recursion was detected", and does not hang.

## 12. Programs in the world

### 56. `randomness` — Randomness

- **Teaches:** `IO.rand` for a random number in a range, why random results are actions, `IO.setRandSeed` to repeat a run, and the pure way: a generator `StdGen` made with `mkStdGen`, `randNat` and `randBool`, which return a value and the next generator, and passing the generator along.
- **Exercise:** `bone-dice`. Set on the landing of `riddle-guardian`: while Sefa writes down riddles, Tobin's dice and lots decide who faces the guardian first.
  1. `rollTotal gen`: roll the dice.
  2. `rollMany count gen`: roll many dice.
  3. `drawLot cup gen`: draw a lot.
  4. `drawingOrder cup gen`: draw every lot.
  5. `replay seed count`: play a game again.
- **Not covered:** the `RandomGen` class, `stdSplit`, `IO.stdGenRef`, `IO.getRandomBytes` and random numbers for cryptography.
- **Lean 4.36 notes:** the first number of a `StdGen` is almost the same for seeds that are close together, so the tests draw several numbers.
  Tests replay a generator, so each task says which calls of `randNat` it makes, and in which order.

### 57. `files` — Files

- **Teaches:** `System.FilePath` and `/`, the parts of a path, `IO.FS.readFile`, `IO.FS.lines`, `IO.FS.writeFile`, appending with `IO.FS.withFile` and the mode `.append`, `pathExists`, `readDir`, `IO.FS.removeFile`, and that a missing file is an error that can be caught.
- **Exercise:** `wax-tablets`. Set at the door of `vault-door`: the door keeps a wax tablet for every visitor, with a line for every code that was tried, and one tablet is Ilva's.
  1. `tabletPath rack visitor`: find a tablet.
  2. `attempts rack visitor`: read the attempts.
  3. `record rack visitor code`: record an attempt.
  4. `visitors rack`: list the visitors.
  5. `wipe rack visitor`: wipe a tablet.
- **Not covered:** binary files, metadata and permissions, `walkDir`, streams and handles kept open, processes.
- **Lean 4.36 notes:** the container of the test runner is read-only except for `/tmp`, so every test works in a directory made by `IO.FS.withTempDir`.
  `readDir` returns its entries in no fixed order.

### 58. `mutable-references` — Mutable References

- **Teaches:** `IO.Ref` and `IO.mkRef`, `get` and `set`, `modify` and `modifyGet`, `swap`, a ref in a structure and a ref kept by an action (a closure), and when `let mut` is enough.
- **Exercise:** `oil-cistern`. Set on the landing in front of the door of `vault-door`: the whole crew fills its lamps from one cistern of oil, which has to keep its own count.
  1. `Cistern.new capacity`: build a cistern.
  2. `Cistern.draw cistern measures`: draw oil.
  3. `Cistern.refill cistern`: refill the cistern.
  4. `fillLamps cistern lamps`: fill the lamps.
  5. `newTally`: count the visits.
- **Left to later concepts:** refs that tasks share → `atomics-and-locks`.
- **Not covered:** `ST`, `ST.Ref` and `runST` (in Lean 4.36, `runST` needs type annotations that the syllabus has not taught), `StateRefT`.

### 59. `concurrency` — Concurrency

- **Teaches:** `Task`, `Task.spawn` and `get`, starting many tasks before waiting for any, `Task.map` and `Task.mapList`, `Task.pure`, actions as tasks with `IO.asTask`, `IO.wait` and `IO.ofExcept`, `BaseIO`, `IO.hasFinished` and `IO.sleep`, and promises (`IO.Promise`).
- **Exercise:** `search-party`. Set on the landing in front of the door of `vault-door`: four galleries open off it, and the crew searches all of them at the same time.
  1. `survey gallery`: search a gallery.
  2. `surveyAll galleries`: search every gallery.
  3. `report searcher count`: write the report.
  4. `muster searchers`: hear everyone out.
  5. `stragglers crew`: call the roll.
- **Left to later concepts:** state that tasks share → `atomics-and-locks`.
- **Not covered:** cancelling a task, `IO.waitAny`, priorities and dedicated threads, `Task.bind`.
- **Lean 4.36 notes:** `IO.asTask`, `IO.wait` and `IO.Promise.new` are `BaseIO` actions, so a `do` block that starts with one needs a type, or Lean takes it for a `BaseIO` block.
  `result!` panics when a promise is dropped unresolved.
  The tests do not depend on timing: where a wrong solution would wait forever, a helper of the test file resolves the promise after one second with a value that fails the test.

### 60. `atomics-and-locks` — Atomics and Locks

- **Teaches:** what a race is (a `get` followed by a `set` on a ref that tasks share), the atomic operations of a ref (`modify`, `modifyGet`, `swap`), a decision and a change in one step with `modifyGet`, `Std.Mutex` and `atomically` for a larger value, reading and writing it with `get`, `set` and `modify`, keeping a check and its change in one block, and deadlocks.
- **Exercise:** `many-hands`. Follows `relic-tags` in the inner vault: the whole crew tags finds at the same time, with one stamp and one ledger.
  1. `stampTag stamp`: press the stamp.
  2. `claim peg name`: claim a row.
  3. `enter ledger find`: enter a find.
  4. `workShift ledger crew`: work a shift.
- **Not covered:** `Std.Condvar` and `atomicallyOnce`, `Std.Channel`, `Std.SharedMutex`, `Std.RecursiveMutex`.
- **Lean 4.36 notes:** `Std.Mutex` needs `import Std`, and the block of `atomically` is a `StateRefT` computation, which is why `state` is a prerequisite.
  No test can prove that a solution has no race: each task has a test in which eight tasks start at the same moment, which a racy solution failed on every run tried here, with several cores.

## 13. More bits

### 61. `byte-arrays` — Byte Arrays

- **Teaches:** `ByteArray` as a packed array of `UInt8`, `ByteArray.empty` and `ByteArray.mk`, `size`, `[i]!`, `[i]?`, `extract`, `toList`, `data`, `push`, `++`, `set!`, loops and `foldl` over bytes, text as bytes with `String.toUTF8` and `String.fromUTF8?`, and numbers of two bytes.
- **Exercise:** `punched-tape`. Follows `prism-lock` inside the reckoner: spools of punched brass tape hold the notes on the upkeep of the machine, one byte to a row.
  1. `checksum tape`: sum the rows.
  2. `readNumber tape position`: read a number.
  3. `punch text`: punch a strip.
  4. `readStrip tape position`: read a strip.
  5. `readTape tape`: read a tape.
- **Not covered:** binary files (`files` is not a prerequisite), `ByteArray.copySlice`, `ByteSlice`, little-endian numbers.
- **Lean 4.36 notes:** `ByteArray` has `BEq` and `ToString`, but no `Repr`, so the tests compare `data`.

### 62. `bit-vectors` — Bit Vectors

- **Teaches:** `BitVec w`, whose width is a part of the type, literals `5#8`, `BitVec.ofNat` and `toNat`, wrapping arithmetic, `getLsbD` and index notation, the bitwise operators, shifts and rotations, changing the width with `++`, `extractLsb'` and `setWidth`, functions for every width, and `toBitVec` and `ofBitVec` of the fixed-width integers.
- **Exercise:** `lantern-signals`. Set at the ring of `seven-lanterns`: the lanterns around the Arbiter are lit and dark in a pattern that changes every hour, and the rule behind it is clockwork.
  1. `light ring lantern`: light a lantern.
  2. `countLit ring`: count the lights.
  3. `turnsUntil ring target`: turn the ring.
  4. `dayAndNight ring`: split day and night.
  5. `nextHour ring`: strike the hour.
- **Not covered:** `bv_decide`, `BitVec.cast`.
  Signed readings (`toInt`, `signExtend`) and proofs by `decide` over a small width are in `about.md` only.
- **Lean 4.36 notes:** `#eval` shows a bit vector in hexadecimal (`0x05#7`), and there is no `popCount`.

---

## Planned work

### Fuller `about.md` files

- **Done (2026-12-21):** every `about.md` holds the whole introduction and adds sections of its own ("Introductions and `about.md` files revised on 2026-12-21").
- **Rule:** `about.md` is no longer a copy of `introduction.md`.
  `bin/sync-concept-introductions` only ties the exercise's `.docs/introduction.md` to the concept's `introduction.md`, so a fix to a passage that both files share has to be made in both.
- **Still open:** links to the matching chapter of *Functional Programming in Lean* and of the Lean reference inside the text of each `about.md` (today they are in `links.json`), and sections on `ForIn` instances and on output formatting.

### Per-task test results

- **Goal:** an exercise is accretive when a student who has done tasks 1 to K as the instructions say, and left the rest of the stub alone, sees every test of tasks 1 to K pass.
- **Done (2026-12-17):** the part that the exercises themselves decide.
  For each of the 49 exercises and each K below its number of tasks (169 prefixes), a solution was built from the exemplar's code for tasks 1 to K and the stub for the rest, on Lean v4.36.0, with warnings allowed.
  For every prefix, the unchanged test file compiles, and a test file that holds only the tests of tasks 1 to K passes.
  Before, ten exercises did not compile for some K (`sleeping-griffin`, `clockwork-scout`, `sealed-chests`, `relic-keeper`, `scroll-catalog`, `dead-reckoning`, `foreign-coins`, `expedition-journal`, `builders-numerals`, `spell-book`), and two stopped at start-up for every K (`arbiters-door`, `night-watch`).
  "Track-wide rules" has the three rules that keep it so, and "Changes made while writing the exercises" lists what changed.
- **Now:** a student still sees test results only once every task is done, except in `spell-book`, whose stub has no `sorry` after task 1.
  Three things stand in the way, each checked on Lean v4.36.0:
  1. *Warnings as errors.*
     `templates/lakefile.toml` passes `-DwarningAsError=true` and the test runner builds with `lake --wfail`, so a `sorry` left in the stub fails the build.
  2. *`sorry` stops the program.*
     Running a `sorry` prints `INTERNAL PANIC: executed 'sorry'` and ends the test program with exit code 1, before `LeanTest` writes `results.json`.
     It is not an exception, so `LeanTest` cannot catch it and report one failed test.
  3. *Tests are computed too early.*
     A test is written `(do return assertEqual expected actual)`, and Lean computes `actual` when the list of tests is built, not when the test runs.
     So the full test file stops at start-up as soon as one later task is still `sorry`, even when only the tests of the finished tasks are asked for.
     Running every test in a process of its own does not help by itself, because every process builds the same list.
     Tried on `ferry-toll` with task 1 done: when `addTest` takes a function (`fun _ => do return assertEqual …`), the three tests of task 1 pass, and the program stops at the first test of task 2.
- **Being worked on (2026-12-17):** results task by task were asked for, and the change is kept out of the concept pull requests, because it also affects the practice exercises.
  Pull request 6 of this repository changes `LeanTest` and the lakefile of every exercise: tests are delayed without a change to any test file, and run in a worker process, so a test that reaches a `sorry` fails alone.
  Draft pull request 1 of `oxe-i/lean-test-runner` changes the test runner to match.
- **Not a shortcut:** `panic! "not implemented"` in place of `sorry`.
  Its parameters are unused, which the linter reports as an error; it needs an `Inhabited` instance, which the types of several exercises do not have; and it returns the default value (`0`, `false`, `""`, `[]`, `none`) and goes on, so a test that expects that value passes for a task that is not done.
- **Decision (2026-12-15):** keep `sorry` in the stubs, as the practice exercises do.
  It still holds: what changes is the test library and the runner, not the stubs.
- **Done when:** both pull requests are merged and deployed, and a stub with only task 1 done shows the tests of task 1 as passed on the website.

### Practice exercises in Learning Mode

- **Now:** no practice exercise lists a concept of this syllabus in `prerequisites` or `practices`, so Learning Mode does not unlock or recommend any of them.
- **Plan:** map each of the track's practice exercises to the concepts it needs and the ones it practices, in a table in this file, then copy the table into `config.json`.
- **Done when:** most practice exercises have `prerequisites`, and each concept is practiced by at least one exercise.

### Promotion out of `reference/`

- **Done (2026-12-17):** the 49 concepts are in `concepts/` and the 49 exercises in `exercises/concept/`, and `reference/` holds only this plan.
  `config.json` lists every concept, and every exercise with `"status": "wip"` and the prerequisites of the table above.
  `reference/config.json.additions` is gone.
- **What checks them now:** `configlet lint`, `bin/sort-concepts --check` and `bin/sync-concept-introductions --check` (the Concepts workflow), `bin/update-from-templates` (pre-commit), and `bin/verify-exercises`, which runs every exemplar against its tests.
  `bin/check-generators`, run by the Test generators workflow, replaces `bin/check-reference-generators`: every exercise, concept and practice, must have a test generator and a test file in sync with it.
  It fails on any uncommitted change in an exercise's folder, so commit before running it.
- **Concepts are `wip` too (2026-12-18):** every entry of the `concepts` array has `"status": "wip"`, the key that exercism/website PR 13720 adds (`wip`, `beta`, `active`; a concept without the key is `active`).
  A `wip` concept is left out of the concept map, the concept count and the track summary, and gets no "new concept" site update until it leaves `wip`.
- **Still to do:** an exercise with the status `wip` is not shown to students, and neither is a concept with the status `wip`.
  Set the exercises to `beta` one section at a time, parents before children, with the concepts they teach, and set `status.concept_exercises` to `true` in `config.json` with the first one, which is what turns Learning Mode on.
- **Done when:** every exercise is `beta` or `active`.

## Deliberately left out of the syllabus

These are left to practice exercises, `about.md` files, or are out of scope for the track.

- **Lean internals and the kernel**: universes, `Sort`, axioms, the kernel, compilation.
- **Advanced proofs**: `calc`, `grind`, `mvcgen`, `conv`, `Classical`, Mathlib (not available to the runner).
- **`import Lean` metaprogramming**: elaborators, `MetaM`, custom tactics (impossible in the runner).
- **Systems features**: processes, time, FFI, `unsafe`.
  Binary files and `ST` with `runST` have no concept either, and are shown in the `about.md` files of `files` and `mutable-references`.
- **More concurrency**: `Std.Condvar`, shared and recursive mutexes.
  Cancelling a task and `Std.Channel` are shown in the `about.md` files of `concurrency` and `atomics-and-locks`.
- **Less common types**: `Sum`, `Float32`, `Std.DHashMap`, iterators (`Std.Iter`), indexed families.
- **Less common classes**: `ForIn` instances for your own types, the `Lawful…` classes.
- **Output formatting**: padding, a fixed number of decimals for a `Float` (`Nat.toDigits` appears in the `about.md` of `byte-arrays`).
- **Build tooling**: Lake, packages, modules beyond `import Std…`.

## Concepts added on 2026-12-21

Fifteen concepts joined the 49, and eight of the 49 gained a section.
The request named twelve topics, `abbrev`, and a broader treatment of inductive types and recursion, and put a deeper treatment of theorem proving off until later.
A review of what the track's practice exercises use and no concept taught gave the rest of the list.

| Topic | Decision | Where |
|---|---|---|
| Randomness | own concept | `randomness` |
| File handling | own concept | `files` |
| Tree maps | own concept | `tree-maps` (with `Std.TreeSet`) |
| Byte arrays | own concept | `byte-arrays` |
| Bit vectors | own concept | `bit-vectors` |
| Mutable references | own concept | `mutable-references` |
| Concurrency | own concept | `concurrency` |
| Atomics and locks | own concept | `atomics-and-locks` |
| Class inheritance | own concept, with structure inheritance and default methods | `inheritance` |
| Interacting with Lean | own concept, taught as debugging | `interacting-with-lean` |
| Functors | own concept | `functors` |
| Applicatives | own concept | `applicatives` |
| Alternatives (added after a review, the same day) | own concept, with `failure` and `guard` | `alternatives` |
| Thunks (added after a question, the same day) | own concept, with lazy and endless data | `thunks` |
| `abbrev` | folded in | `tuples` (naming a type), `type-classes` (instances and type names); the stub of `star-chart` uses it |
| Inductive types, broader | one new concept and two new sections | `mutual-recursion` (mutual and nested types); `inductive-types` (enumerations and structures as special cases); `recursive-types` (`Nat` and `List` as types of the library) |
| Recursion, broader | one new concept and two new sections | `mutual-recursion` (functions that call each other); `recursion` (several cases and calls, recursion on two values); `tail-recursion` (`let rec`) |
| `=` and `==`, `DecidableEq` | folded in | `propositions`, and a row in the table of `deriving` |
| `mutual`, `let rec`, default methods, `panic!`, `dbg_trace`, `#guard` | covered by the lines above | |

Why each topic got the place it has:

- **A concept of its own** where the topic has an interface of its own that an exercise can practice for four or five tasks, and where no existing concept could take it without doubling in length.
- **`inheritance` is one concept, not two.** `extends` works the same way for structures and for classes, and default methods are what makes a class hierarchy useful.
- **`functors` before `monads`, `applicatives` after.** `Functor` only needs `type-classes`.
  `applicatives` needs `monads` for its main point, the comparison with `do`: an applicative can go on after a failure, and gather every error.
- **`atomics-and-locks` needs `state`**, because the block of `atomically` reads and writes the locked value with `get`, `set` and `modify`.
- **`interacting-with-lean` is a debugging exercise.** Its tools leave no trace in a finished solution, so the stub is a program with four mistakes, each of which one tool finds quickly.
- **`abbrev` is two short sections**, not a concept: it is one keyword, and its only surprise (instances) needs `type-classes`.
- **`alternatives` after `applicatives`.** `Alternative` extends `Applicative`, and the pair reads best together: `<*>` needs every part to succeed, and `<|>` needs one.
  The exercise mirrors `hoist-manifest`: there `<*>` gathers the faults of every part, and here `<|>` gathers the reasons of every try.
- **All fifteen are side chapters.** None is a prerequisite of a concept of the main line, so the story's ending needs none of them, and the seven story prerequisites are as they were.

Still left out, and why:

- **A deeper treatment of theorem proving** (more tactics, induction over lists and trees, proofs about the student's own functions): put off until later, as asked.
- **Indexed families** (`Vector`-like types written by hand): they belong with that later work on proofs and dependent types.
- **`ForIn` instances and output formatting**: each is small, and neither has a natural exercise of its own; they fit the `about.md` files of `loops` and `strings` ("Planned work").
- **`ST` and `runST`**: no concept of their own, because in Lean 4.36 `runST` needs a type annotation that takes some explaining; the `about.md` of `mutable-references` shows them.
- **Condition variables**: left out of `atomics-and-locks` to keep it short; channels are shown in its `about.md`.

- **`thunks` was added last**, after the question whether the syllabus had a concept for them.
  It had none, and three concepts used the idea without a name: the second argument of `seq` (`applicatives`) and of `orElse` (`alternatives`), and the function that `Task.spawn` takes (`concurrency`).
  It follows `recursive-types` and `termination`, because its main use is a recursive type with a thunk in it, and an endless value of such a type needs `partial`.
  Nothing depends on it, so those three concepts keep their own short notes.
  A practice exercise on a generic infinite list is planned, so the concept exercise gives its type and stays away from `iterate`, `repeat` and `map`.

What a review on the same day changed:

- **Tone.** The first versions of the thirteen introductions were terse, at about 550 words each.
  They were rewritten at about twice that length, after the concepts of the x86-64 Assembly and RISC-V tracks: each opens with the problem that the idea solves, puts new terms in bold where it defines them, walks through its examples, and uses tables and note blocks.
  The examples and the functions covered stayed the same, so the exercises did not change, apart from two examples that did not run as they stood and were corrected (the tree set of `tree-maps` now imports `Std.Data.TreeSet`, and the first example of `files` creates its directory first).
- **`monads` was rewritten in the same way**, because it is the concept that `functors` and `applicatives` lean on: it now starts from three functions that look alike, shows the nested `match` that `do` replaces, and translates a `do` block into `bind` line by line.
  Its exercise, `expedition-journal`, did not change.
- **`alternatives` was added**, with `failure` and `guard`, which this list had first left to an `about.md`.
  Before, `<|>` appeared once, for `Option` only, in `option`, and no concept taught `guard`.
  `pattern-matching` still says that `match` has no guards, and `alternatives` says that `guard` is an ordinary function that has nothing to do with them.

What changed in the tools:

- The test generator needed no change: every new exercise uses `call` cases, and a test prelude where it needs helpers.
- The accretive audit in the project files learned to treat a `mutual … end` block as one declaration, and the check of the instructions' examples learned `#eval` over several lines and blocks that restate an `abbrev`.
- All 15 new exercises pass the audit for every prefix of tasks, and every `#eval` example of their instructions gives the value in its comment.

## Introductions and `about.md` files revised on 2026-12-21

After the review of the new concepts, the other 48 were revised in the same direction, and all 63 that existed then were split into a focused `introduction.md` and a fuller `about.md`.
The request set four rules, which are now among the goals: length follows difficulty, each concept is written for what a student from another mainstream language finds hard at that point, the introduction keeps to the central topic and to what the exercise needs, and `about.md` may go further.

What changed in the text:

- **Every introduction opens with the problem** that the idea solves, and says where Lean differs from Python, JavaScript or Java: no truthiness in `booleans`, subtraction that stops at `0` in `numbers`, values that never change in `lists` and `mutable-references`, an action that is a description and not a result in `io`, a statement that is a type in `propositions`.
- **Hard steps are walked through in tables**: the calls of a recursive function, the accumulator of a fold, the state from line to line of a `StateM` block, the goal after each tactic, the expansion of a macro step by step.
- **Length follows difficulty.** The introductions run from about 250 words (`booleans`) to about 1,400 (`propositions`, `alternatives`), with an average near 780; an `about.md` is about half as long again as its introduction.
- **Every `about.md` holds the introduction and adds to it.**
  Typical additions: conversions between `Nat` and `Int` and division by zero (`numbers`), `foldr`, `zip` and `partition` (`list-functions`), hash sets (`hash-maps`), instances behind `abbrev` and `def` (`type-classes`), `try … catch` for `Except` (`do-notation`), `ReaderT` and `StateT` over `IO` (`monad-transformers`), two's complement (`fixed-width-integers`), proofs as values for every connective, `∃` and `#print axioms` (`propositions`), `apply`, `rw`, `have`, `obtain` and induction on lists (`tactics`), types that compute and functions that take a proof (`dependent-types`), hygiene and macros for commands and tactics (`macros`), the functor, monad and applicative laws, `ST` and `runST` (`mutable-references`), cancellation and `IO.waitAny` (`concurrency`), channels (`atomics-and-locks`), byte order and the layout of UTF-8 (`byte-arrays`), signed readings (`bit-vectors`).

What moved, and what did not:

- **Out of an introduction, into `about.md`**, when no exercise needs it: `private` (`namespaces`), `qsort` (`ordering`), `DecidableEq`, `Inhabited` and `ltOfOrd` (`deriving`, `propositions`), `Nat.testBit` (`bitwise-operations`), postfix operators (`notation`), `<&>` and the two functor laws (`functors`), `<$>` (`monads`, which `functors` now teaches), `<|>` on `Except` and `IO` and `optional` (`alternatives`), `#print` (`interacting-with-lean`), `foldl` on a tree map, `randBool`, `Task.mapList`, the `for` loop over a byte array, and `bits[i]`, `setWidth` and `toBitVec` (`bit-vectors`).
- **Kept in an introduction** although it is a detail, because a later exercise uses it: `Int.natAbs` (`numbers`), the anonymous constructor and `mk` (`structures`), `if let`, `isSome` and `isNone` (`option`), `filterMap` (`list-functions`), hexadecimal and binary literals (`fixed-width-integers`), `Task.pure` and promises (`concurrency`).
  Before anything left an introduction, the exemplars, instructions and later introductions were searched for it.
- **Added to an introduction**, because an exercise relied on it and no introduction taught it: `List.range` (`lists`), `unfold f at h` and the `unsolved goals` message as a way to see the proof state in Exercism's editor (`tactics`), and the property of a subtype as the proof that an index is in range, with `Vector.ofFn` (`subtypes`, for the last task of `guardians-scale`).

Mistakes that running every example brought out:

- `chars`: a Unicode escape is `'\u03bb'`, with four hexadecimal digits.
- `tuples` and `ordering`: tuples have no `<` and no `compare` by default, so those examples went.
- `function-arguments`: a default argument is filled in even when the function is passed as a value.
- `coercions`: with the expected type `Int`, `a - b` on two `Nat`s is computed on `Int`; the gap only shows when the subtraction is bound first, without a type.
- `loops`: `+=` is a syntax error, and the text now says so.
- `monad-transformers`: the function is `monadLift`.

How it is kept consistent:

- The two files of a concept are generated from one source, in which the passages for `about.md` alone are marked, so the shared text cannot drift.
  The sources and the build script are in the project files (`concept-sources/`), outside the repository.
- The build runs every Lean block of both files with the toolchain of the track, and compares each `-- result` comment with what Lean prints.
  The only messages left are the examples that are meant to fail, and two whose result is random by design.
- The exercises did not change: instructions, hints, stubs, exemplars and tests are as they were, and each `.docs/introduction.md` follows its concept.

## Changes made while writing the exercises

All 46 new concepts are written, and every exemplar passes its generated tests on Lean v4.36.0.
The task lists above match the exercises as written.
Beyond renamed or added tasks, these choices changed the plan:

- **Stubs must compile.** A type that the stub's signatures mention in an applied form (`Chest α`, the `Relic` class), or that the tests write as a literal (`Glyph`, `Vec2`, `Load`), is given in the stub, and the task to define it was dropped.
  Students still define types that the stub only names bare (`Lantern`, `Member`, `Chamber`, `WithdrawError`, `Cave`), and add the `deriving` clause of `Scroll`.
  A stub with such a type compiles because Lean binds an unknown name in a signature as an implicit type variable, so the type has to carry the exact name and stand above the functions.
  The hints warn that a misspelled or misplaced type name is not reported as unknown, but quietly becomes a type variable, and `generics` explains why.
- **`tail-recursion`** only needs `recursion` (it was briefly drafted with `local-definitions` too, which is already an ancestor).
- **`fixed-width-integers`** does not use lists, so that it only needs `tuples` (for the result of `addWithCarry`), which already comes after `conditionals`.
- **`deriving`** uses a `HashMap Scroll Nat` inside `mostCopies`, rather than in a signature, so that the stub compiles before `Scroll` derives `Hashable`.
- **`tactics`** is an inquest about axioms instead of a set of facts about functions, so that no step can be computed and each one needs its tactic; `induction` is practiced on `Nat` only.
- **`propositions`** gained the sections "Known facts" (`axiom`) and "Using a fact", **`lists`** gained `idxOf?`, and **`numbers`** gained `Int.natAbs`, so that no exercise relies on something that its instructions or hints would have to teach.
- **`macros`** names its last macro `unless!`, because `unless` is already a keyword of `do` blocks.
- **Accretive stubs.** After an audit of every task prefix (see "Per-task test results"), twelve exercises changed so that their tests compile and pass task by task.
  - The stub now declares what a later task's tests need: the default value of `withDiscount` (`sleeping-griffin`), the `ToString` instance (`scroll-catalog`), the `Relic Chime` instance (`relic-keeper`), and the `Add`, `Sub`, `Neg` and `HMul` instances (`dead-reckoning`).
  - The declaration that the student writes without a stub moved to task 1: `wind` in a `namespace` block instead of `circlePillar` (`clockwork-scout`), the signature of `store` instead of `takeOut` (`sealed-chests`), the `Coe` instance, by swapping tasks 1 and 2 (`foreign-coins`), the `OfNat Vec2 0` instance, which was task 4 (`dead-reckoning`), the `Monad` instance, which joined `pure` and `bind` in task 1 (`expedition-journal`), and all three operators (`builders-numerals`).
  - `spell-book` got placeholder macros, and its compile-time check of the error of task 3 became an ordinary test.
  - The answers of `arbiters-door` and `night-watch` became `noncomputable`, and the tests no longer compare them with `==`: the theorem about the answer is the check.
- **Given facts in a read-only file (2026-12-18).** The proof exercises were compared with the practice exercises that require a proof.
  - `reverse-list`, the one practice exercise where the student writes a proof, checks it with a top-level `theorem check … := by exact …` in the test file and an empty test suite: it reports no tests, and it is all or nothing.
    The concept exercises keep each theorem as a test case with a task id, so that it shows as a named test under its task and can fail alone.
  - `reverse-list` keeps the function it gives in `Extra.lean`, an `editor` file that the student cannot change in the online editor.
    `arbiters-door` and `night-watch` now do the same with their given types, definitions and axioms, which used to stand in the student's file, where an axiom could be weakened.
- **Prerequisites that follow the story (2026-12-17).** Before, every chapter stood alone, and the tree only followed the Lean that an exercise needs.
  Several chapters still leaned on a chapter that a student might not have unlocked yet, so the tree and the openings changed together ("The story" has the rules).
  - Seven prerequisites were added for the story (the table in "The story").
  - Prerequisites that these made redundant were dropped, since an earlier concept now implies them: `function-composition` from `namespaces` and `list-functions`, `inductive-types` and `higher-order-functions` from `option`, `namespaces` from `hash-maps` and `generics`, `arrays` from `ordering`, `hash-maps` from `deriving`, `io` from `monads`, `io-errors` from `monad-transformers`, `generics` from `tactics`, `loops` from `macros`, and `local-definitions` from `pattern-matching`.
    No exercise lost a concept that it needs: each of these is still an ancestor.
  - Proofs now unlock late: `propositions` comes after `monads`, so sections 9 and 10 open only at the end of section 7, and `notation` and `macros` come after `subtypes`.
  - The openings of 17 exercises were reworded, so that each one builds only on chapters before it in the tree, or says what it needs itself.
    The Brass Reckoner moved from behind the last door of the vault to a hidden room off the star hall, where its concept unlocks.
    `lens-grinder` and `captains-log` each gained a clue for the ending.
    An example of `guardians-scale` names an automaton instead of a golem, because golems belong to a side chapter.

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
