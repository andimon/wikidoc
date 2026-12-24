#!/bin/sh
# Retakes the README's screenshots of index.html, with Firefox.
# Uses its own temporary profile, so it also works while Firefox is open. The
# profile is in the home folder: a Firefox installed as a snap cannot use /tmp.
set -eu
cd "$(dirname "$0")/.."
profile=$(mktemp -d "$HOME/wikidoc-firefox.XXXXXX")
trap 'rm -rf "$profile"' EXIT
# Always light (1), whatever the system setting is.
echo 'user_pref("layout.css.prefers-color-scheme.content-override", 1);' > "$profile/user.js"

take() {
  timeout 60 firefox --headless --no-remote --profile "$profile" --window-size="$2" \
    --screenshot "$PWD/screenshots/$1.png" "file://$PWD/index.html"
}

take desktop 1280
take phone 420
