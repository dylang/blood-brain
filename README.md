<img src="assets/icon.svg" width="72" height="72" alt="">

# Blood Brain

[![CI](https://github.com/dylang/blood-brain/actions/workflows/ci.yml/badge.svg)](https://github.com/dylang/blood-brain/actions/workflows/ci.yml)

A Mac app for what you know and what you owe people. Type one line, and it works out whether it is a fact or something to do, who it is about and when it is due.

**Written in [Blood](https://blood-lang.org/)**, window and all. It is a side project for learning the language, made for one person on one Mac.

![The main window. Facts and actions side by side, with the plan for today. Actions carried over have a tag, from a grey outline for 1 day to red with a flame for 9.](docs/images/today.png)

*Everything in these pictures is invented sample data.*

## What it does

- **Capture.** `call @maya by 4pm today` becomes an action for Maya, due at 4:00 PM, on Today. `@maya is back Friday` stays a fact.
- **Floating panel.** `Control Option Space` opens it over any app. It counts down to your next meeting, and **Get ready** lists what is open with the people in it.
- **Ask Brain.** End a line with `?` and the notes that match show at once. Claude then writes a short answer from them and says which notes it used. An answer that names no real note is thrown away.
- **Meetings.** Your day as a strip. Paste notes into a meeting and choose which facts and actions to keep.
- **Today.** Actions sit beside your meetings by the hour. What you do not finish carries over by itself, with a tag that gets louder the longer you leave it.
- **Find.** One box searches people, projects, tags, notes, meetings, past questions and finished work.
- **Work Complete.** Everything you finished, by date.
- **Reminders** on any fact or action.
- **Phone.** Today can stay in step with a list in Apple Reminders.

![Ask Brain. The question is who will help with self-serve runners. The answer is Maya from IT, above the note it came from.](docs/images/ask.png)

![Meetings. The day is a strip of meetings. Two suggestions from pasted notes each have Keep, Pin and Skip.](docs/images/meetings.png)

<img src="docs/images/panel.png" width="480" alt="The floating panel. Budget review starts in 8 minutes, with open actions and facts about the two people in it.">

![Find, with nexus typed. It lists matching people, a project and notes, with one person open beside them.](docs/images/find.png)

![Connections. Calendar, phone list and AI answers each have a test button and show whether they work.](docs/images/connections.png)

## Try it

You need an Apple silicon Mac, Xcode's command line tools and Blood 0.0.25.

```sh
curl -fsSL https://blood-lang.org/install.sh -o install.sh   # read it before you run it
sh install.sh --version 0.0.25
export BLOOD_TOOLCHAIN=0.0.25
blood pkg fetch
sh build.sh                                                  # makes "build/Blood Brain.app"
```

It opens invented sample data in `~/BloodBrain Sample`. Written answers need [Claude Code](https://claude.com/claude-code), signed in.

## What is not done

- **Your own calendar and lists.** The app only uses a calendar, a Reminders list or a file named "Blood Brain test".
- **Calendar and Reminders are only tested with stand-ins.** The automated tests never touch the real ones.
- There is no signed download. macOS may ask for permissions again after each build.

## Your notes

Notes are plain Markdown files and an append-only log, in a folder on your Mac. There is no server, account or tracking. Asking a question sends it and up to 12 matching notes to Claude. Meeting notes you paste go there too. Choosing **Search with sources** in Connections turns that off. See [PRIVACY.md](PRIVACY.md).

## More

- [How it works](docs/how-it-works.md): the design, the tests, the speed, and what Blood 0.0.25 could not do.
- The look is inspired by [Leech](https://github.com/cyriltovena/leech) and [Pulse](https://github.com/cyriltovena/pulse), two Mac apps written in Blood.
- Made with [Claude Code](https://claude.com/claude-code) in [T3 Code](https://t3.codes). Most of the code is written by AI, so read it before you trust it.

[MIT license](LICENSE)
