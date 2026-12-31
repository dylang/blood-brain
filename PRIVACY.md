# Privacy

Blood Brain keeps your notes on your Mac. It has no server, no account, no analytics and no crash reports.

| What | Where it goes |
| --- | --- |
| Notes, people, projects | Markdown files, a log and a search index in one folder on your Mac. They are not encrypted by the app, so turn on FileVault. |
| Calendar | Read only, if you turn it on. The app never adds, changes or deletes an event, and the build fails if its calendar code contains a call that could. Meetings stay in memory. One is saved, with its title, times and known people, when you link a note to it. |
| Apple Reminders | Off until you turn it on. Items on Today are copied to one list, and changes to that list are copied back. If the list is in iCloud, Apple syncs it to your other devices. No other list is read. |
| Questions | A question you ask sends its text and up to 12 matching notes to Anthropic, through the `claude` command on your Mac and under your own account. A note goes with its dates, its meeting's name, and the names of its people and projects. The question, the answer and which notes were used are saved in the log. |
| Meeting notes | Notes you paste, or a file you choose, go to Anthropic the same way, with the meeting's name and day. The full text is not saved. Suggestions wait in `suggestions.json` until you keep or skip them. |
| Test button | In Connections it sends Claude one invented question, and none of your notes. |
| Notifications | A reminder shows the text of its note, also on the lock screen if your Mac shows previews there. |

macOS has no read-only permission for calendars, so it asks for full access. The app only reads.

**To send nothing to Claude,** choose **Search with sources** in Connections. Questions then only find notes, and meeting notes are read by simple rules on your Mac.

**The private content check** holds a line that looks like it has a phone or account number, or a word on your own list, until you change it. Lines it holds in meeting notes, and saved notes with a word you blocked later, are not sent to Claude. It works from simple rules and will miss things. Do not rely on it alone.

**To delete everything,** quit the app and delete its folder, `~/BloodBrain Sample`. Reminders it made stay in your list until you delete them there.

Found a problem? [Open an issue](https://github.com/dylang/blood-brain/issues), without any private notes in it.
