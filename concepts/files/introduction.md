# Introduction

What a program prints is gone when the program ends.
To keep something, or to read what another program left behind, a program uses files.
Lean's functions for files are `IO` actions, and most of them are in the namespace `IO.FS`.

## Paths

A path says where a file or a directory is.
Its type is `System.FilePath`, and a string literal can stand wherever a path is expected.
The operator `/` joins a directory and a name into a longer path.

```lean
def notes : System.FilePath := "journal" / "day1.txt"

#eval notes.toString  -- "journal/day1.txt"
#eval notes.fileName  -- some "day1.txt"
#eval notes.fileStem  -- some "day1"
#eval notes.extension -- some "txt"
#eval notes.parent    -- some (FilePath.mk "journal")
```

These functions only look at the text of the path.
They do not check whether the file exists.

## Writing and reading

`IO.FS.writeFile` writes a string to a file.
It creates the file if there is none, and replaces everything in it if there is one.
`IO.FS.readFile` returns the whole content of a file as one string, and `IO.FS.lines` returns its lines as an array, without the newline at the end of each.

```lean
def firstDay : IO (Array String) := do
  IO.FS.writeFile notes "left Saltmere\ncrossed the Wend\n"
  IO.FS.lines notes

#eval firstDay -- #["left Saltmere", "crossed the Wend"]
```

The directory of the file has to exist.
`IO.FS.createDirAll` creates a directory, together with the directories above it that are missing.

## Adding to a file

To add to a file without losing what is in it, open it in the mode `.append`.
`IO.FS.withFile` opens a file, passes a handle for it to your function, and closes the file when the function is done.
`putStrLn` writes a line through the handle.

```lean
def addLine (line : String) : IO Unit :=
  IO.FS.withFile notes .append fun handle =>
    handle.putStrLn line
```

A file that does not exist yet is created.
The other modes are `.read` and `.write`, and a handle that is open for reading has `getLine`, like the standard input.

## Missing files

`pathExists` tells whether a path leads to anything, and `isDir` whether it leads to a directory.

```lean
def hasNotes : IO Bool :=
  notes.pathExists
```

Reading a file that does not exist throws an `IO` error, which `try … catch` handles like any other.

```lean
def readOrEmpty (path : System.FilePath) : IO String := do
  try
    IO.FS.readFile path
  catch _ =>
    return ""
```

## Directories

`readDir` returns the entries of a directory, as an array in no particular order.
Each entry has a `fileName`, which is a `String`, and a `path`, which includes the directory.

```lean
def fileNames (dir : System.FilePath) : IO (List String) := do
  let mut names := []
  for entry in ← dir.readDir do
    names := entry.fileName :: names
  return names
```

`IO.FS.removeFile` deletes a file, and throws an error when there is none.

To try things out without leaving files behind, use `IO.FS.withTempDir`.
It creates a new, empty directory, passes its path to your function, and removes the directory with everything in it afterwards.

```lean
#eval IO.FS.withTempDir fun dir => do
  IO.FS.writeFile (dir / "a.txt") "one\ntwo\n"
  IO.FS.withFile (dir / "a.txt") .append fun handle =>
    handle.putStrLn "three"
  IO.FS.lines (dir / "a.txt")
-- #["one", "two", "three"]
```
