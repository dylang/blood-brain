# How it works

| Folder | What it holds |
| --- | --- |
| `core/` | The rules: reading a typed line, dates, search, merging, rollover. It cannot reach a disk, clock or network. |
| `link/` | The only package that reaches outside: Calendar, Reminders and the `claude` command. |
| `app/` | The window, the panel and the files on disk. |

- `app/app.blood` decides everything. Messages go in, jobs come out, so every action is tested without a window.
- `app/work.blood` saves on a second thread, so a slow disk never holds up typing.
- `app/window.blood` is the only place where those two, the screens and the Mac meet.
- **The log is the truth.** Each change is appended and flushed first. The search index and the Markdown files are rebuilt from it.
- Markdown edited in another app is read back in. If an edit is unclear, your file is kept and the app's version is saved beside it.

## Answers from Claude

- The app finds the notes itself (`core/find.blood`), so they show at once and also when Claude cannot be reached.
- Claude gets the question and at most 12 notes through standard input, never on the command line, which other programs can read. It runs with no tools and no settings.
- Each answer must name the notes it used. No source, or one that was not sent, and the answer is thrown away (`check_answer` in `core/ask.blood`).
- Suggestions from meeting notes must name the line they came from. If they do not, or Claude fails, simple rules read the notes instead.
- The scripted checks below use a stand-in for Claude (`app/canned.blood`), so they send nothing.

## Sync with Reminders

"Newest copy wins" loses a finished item: check it here while offline, move its date on the phone, and sync brings back the unchecked copy.
So each field is compared with the last synced copy, and both changes are kept.

A sync is planned in `core/sync.blood`, saved, sent, then confirmed, so the app may stop at any point. A test runs 300 random mixes of
changes and stops, and both sides must end the same.

## Tests

```sh
export BLOOD_TOOLCHAIN=0.0.25 O=$(mktemp -d); mkdir $O/pics
blood pkg fetch
blood test core; blood test link; blood test app
blood build app --release -o $O/brain

$O/brain $O/links check-connections $O/pics   # clicks through Connections and Get ready
$O/brain $O/tour check-pictures $O/pics       # a picture of each screen
$O/brain $O/day check-day                     # a workday in the real windows. Hands off for 90 seconds, screen unlocked
$O/brain $O/kills check-kills $O/brain 250    # forced quits while saving
$O/brain $O/speed check-speed 50000           # speed on disk
$O/brain 50000 check-typing                   # time from a key to the finished layout
```

`check-connections` ends at **Get ready**, so put a `Sample calendar.ics` with a meeting in the next 10 minutes in its folder first.
The tests also cut the power, in a simulated disk, at every write.

`build.sh` stops if the app names any calendar call, or if `link/` names one that could change a calendar.

## Speed

Measured on one Mac with 50,000 notes.

| | Measured | Target |
| --- | --- | --- |
| A key to finished layout | 9 ms at worst | 16 ms |
| Save on disk, slowest of 100 | 13 ms | 50 ms |
| Search, slowest of 100 | 22 ms | 50 ms |
| Find the notes for a question | 105 ms | 200 ms |
| Rebuild the search index | 2.0 s | 10 s |

With the sample data the app is ready to type in 0.2 s, and uses 0.1% of the processor at rest.

## What Blood 0.0.25 could not do

- **Emoji and dictation** do not work in its text field, so the app uses Apple's text box.
- **A worker thread may not make an Objective-C block,** and Apple only lists reminders through one. The main thread makes one at the start and the worker borrows it (`open_tray` in `link/apple.blood`).
- **Two windows wake it 60 times a second.** The app sleeps until macOS has an event instead (`rest` in `app/native.blood`).
- **It does not tell `Cmd W` from `Cmd Q`,** or pass on a click on the Dock icon. `app/window.blood` and `app/native.blood` do both.
- **The back and forward buttons of a mouse** are not passed on, so they do nothing.
- **`blood check .`** reports errors inside Blood's own `objc` package once two packages use it. Check one package at a time.
