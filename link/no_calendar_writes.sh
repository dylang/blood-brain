#!/bin/sh
# Fails if any given file names a call that adds, changes or deletes a calendar or an event,
# or one that sends a message whose name is made at run time.
writes='saveEvent|removeEvent|eventWithEventStore|saveCalendar|removeCalendar|"commit:"|EKEventEditViewController'
hidden='performSelector|objc_msgSend|sel_registerName|sel_getUid|NSSelectorFromString|NSInvocation|dlsym|NSAppleScript|osascript'
if grep -nE "$writes|$hidden" "$@"; then
    echo "FAIL calendar code may only read" >&2
    exit 1
fi
