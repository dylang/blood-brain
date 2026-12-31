#!/bin/sh
# Builds "Blood Brain.app" into build/. It opens invented sample data only.
set -eu
cd "$(dirname "$0")"
export BLOOD_TOOLCHAIN=0.0.25

# The build stops here if the app could touch a calendar, or if the one package that reads it could change it.
sh app/no_calendar.sh
sh link/no_calendar_writes.sh link/*.blood

# The version is 0.<milestone>.<build>. The milestone is set by hand in app/version.blood.
was="$(sed -n 's/.*VERSION: str = "\(.*\)"/\1/p' app/version.blood)"
version="${was%.*}.$((${was##*.} + 1))"
sed -i '' "s/\"$was\"/\"$version\"/" app/version.blood

# Made next to the old app and swapped in at the end, so a copy that is open keeps running.
old="build/Blood Brain.app"
app="build/new/Blood Brain.app"
rm -rf build/new
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
blood build app --release -o "$app/Contents/MacOS/blood_brain"
cp app/Info.plist "$app/Contents/Info.plist"
plutil -replace CFBundleShortVersionString -string "$version" "$app/Contents/Info.plist"
plutil -replace CFBundleVersion -string "${version##*.}" "$app/Contents/Info.plist"

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
qlmanage -t -s 1024 -o "$work" assets/icon.svg >/dev/null 2>&1
set="$work/icon.iconset"; mkdir "$set"
for n in 16 32 128 256 512; do
    sips -z $n $n "$work/icon.svg.png" --out "$set/icon_${n}x$n.png" >/dev/null
    sips -z $((n * 2)) $((n * 2)) "$work/icon.svg.png" --out "$set/icon_${n}x$n@2x.png" >/dev/null
done
iconutil -c icns "$set" -o "$app/Contents/Resources/icon.icns"

codesign --force --sign - "$app"
rm -rf "$old"
mv "$app" "$old"
rmdir build/new
echo "built $version, $PWD/$old. If it is open, quit it and open it again."
