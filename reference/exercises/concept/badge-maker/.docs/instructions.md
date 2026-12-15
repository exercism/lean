# Instructions

You are printing name badges for a programming conference.
Every badge has a number, the attendee's name, and their role at the conference.

## 1. Format the name

Badges show the first name with a capital first letter, and the last name in capitals.
The rest of the first name is left as it was typed.

Define `displayName`, a function with two parameters, the first name and the last name.
It returns the name as it is shown on a badge.

```lean
#eval displayName "ada" "lovelace" -- "Ada LOVELACE"
#eval displayName "Grace" "Hopper" -- "Grace HOPPER"
```

## 2. Format the role

Roles are shown in capitals.
Attendees without a special role have an empty string as their role, and are shown as `ATTENDEE`.

Define `roleLabel`, a function that takes a role.
It returns the role as it is shown on a badge.

```lean
#eval roleLabel "speaker" -- "SPEAKER"
#eval roleLabel ""        -- "ATTENDEE"
```

## 3. Build the badge line

A badge line has the badge number after a `#`, then the name, then ` - `, then the role.

Define `badgeLine`, a function with four parameters: the first name, the last name, the role, and the badge number.
It returns the full badge line.

```lean
#eval badgeLine "ada" "lovelace" "speaker" 42 -- "#42 Ada LOVELACE - SPEAKER"
#eval badgeLine "grace" "hopper" "" 7         -- "#7 Grace HOPPER - ATTENDEE"
```

## 4. Check the length

The badge printer can print at most `30` characters on a line.

Define `fitsOnBadge`, a function with the same four parameters as `badgeLine`.
It returns `true` when the badge line fits on a badge.

```lean
#eval fitsOnBadge "ada" "lovelace" "speaker" 42           -- true
#eval fitsOnBadge "alexander" "humboldt" "organizer" 1234 -- false
```
