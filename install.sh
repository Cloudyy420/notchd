#!/bin/sh
# Installs notchd: downloads the latest release, checks it is signed by notchd's developer,
# puts it in Applications and opens it.
#
#   curl -fsSL https://raw.githubusercontent.com/Cloudyy420/notchd/main/install.sh | sh
#
# Downloaded with curl, the app carries no quarantine flag, so macOS opens it without the
# "could not verify" block. The signature check below stands in for that: only a notchd signed
# by its developer (Apple team 89GD3YHJVX) is installed.
set -eu

URL=${NOTCHD_ZIP_URL:-https://github.com/Cloudyy420/notchd/releases/latest/download/notchd.zip}
RULE='identifier "local.my-notch" and anchor apple generic and certificate leaf[subject.OU] = "89GD3YHJVX"'

TEMP=$(mktemp -d)
trap 'rm -rf "$TEMP"' EXIT

echo "Downloading notchd..."
if ! curl -fsSL "$URL" -o "$TEMP/notchd.zip"; then
    echo "Couldn't download notchd. Check the connection and try again." >&2
    exit 1
fi
if ! ditto -x -k "$TEMP/notchd.zip" "$TEMP/unpacked" 2>/dev/null || [ ! -d "$TEMP/unpacked/notchd.app" ]; then
    echo "The download is damaged. Try again." >&2
    exit 1
fi
if ! codesign --verify --strict --deep -R="$RULE" "$TEMP/unpacked/notchd.app" 2>/dev/null; then
    echo "The download isn't signed by notchd's developer, so it was not installed." >&2
    exit 1
fi

# Testing: NOTCHD_DEST installs there and leaves other apps alone; NOTCHD_APPLICATIONS stands
# in for /Applications.
APPS=${NOTCHD_APPLICATIONS:-/Applications}
if [ -n "${NOTCHD_DEST:-}" ]; then
    DEST=$NOTCHD_DEST
else
    DEST=$APPS
    [ -w "$DEST" ] || DEST="$HOME/Applications"
    # The running copy makes way, and so does MyNotch: notchd's old name, the same app underneath.
    pkill -x notchd 2>/dev/null || true
    pkill -x MyNotch 2>/dev/null || true
    sleep 1
    N=0
    for OLD in "$APPS/MyNotch.app" "$HOME/Applications/MyNotch.app"; do
        N=$((N + 1))
        if [ -d "$OLD" ] && [ -w "$(dirname "$OLD")" ]; then
            mkdir -p "$HOME/.Trash"
            mv "$OLD" "$HOME/.Trash/MyNotch $(date '+%Y-%m-%d %H.%M.%S') ($N).app"
            echo "Moved the old MyNotch from $(dirname "$OLD") to the Bin."
        fi
    done
fi

mkdir -p "$DEST"
rm -rf "$DEST/notchd.app"
ditto "$TEMP/unpacked/notchd.app" "$DEST/notchd.app"
echo "Installed notchd in $DEST."
[ -n "${NOTCHD_NO_OPEN:-}" ] || open "$DEST/notchd.app"
echo "Hover over the notch (or the thin line at the top of the screen) to open it."
