#!/bin/sh
# The app and its core have no calendar code at all, so any mention of Apple's calendar framework fails the build,
# and so does any call whose name is made at run time. `sel_registerName` is allowed only where the text box
# and the menu bar icon name their own methods. Reading the calendar is in link/, a
# package of its own, under link/no_calendar_writes.sh, which allows no exceptions.
set -eu
cd "$(dirname "$0")/.."
calendar='EventKit|EKEvent|EKCalendar|EKSource|saveEvent|removeEvent|saveCalendar|removeCalendar|calshow|com\.apple\.iCal'
hidden='performSelector|objc_msgSend|sel_getUid|NSSelectorFromString|NSInvocation|dlsym|NSAppleScript|osascript|@objc\("doCommandBySelector'
if grep -nE "$calendar|$hidden" app/*.blood core/*.blood; then echo "FAIL the app may not touch a calendar" >&2; exit 1; fi
if grep -n "Kit.sel(" app/*.blood | grep -vE 'c"(performKeyEquivalent:|textView:doCommandBySelector:|textDidChange:|textViewDidChangeSelection:|open:|reopen:reply:)"'; then
    echo "FAIL a method name that is not on the list" >&2; exit 1
fi
