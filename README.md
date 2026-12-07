# notchd

A small, lean bar that lives around your MacBook's notch. Hover over the notch and it opens.

- **Music**: Spotify, Apple Music, YouTube Music and other players, with artwork, controls and
  seeking. When several apps play, pick which one the notch shows.
- **Claude Code, Codex, Antigravity CLI and opencode**: what your sessions are doing, your usage
  limits (Claude Code and Codex; for opencode, the context's fill, the cost, and any limit
  reached), and a light and a sound when one finishes.
- **Focus**: a pomodoro timer, and a task list whose tasks can ring as reminders (drag a task
  to reorder it).
- **System**: CPU and memory with the apps using most of each, and a speed test.
- **Devices**: your Bluetooth devices with their battery levels, and a warning when one runs low.
- **Shelf**: park files in the notch and drag them out later. Select several (click, ⌘-click,
  ⇧-click, or Select all) to send, remove or drag them together. Settings › Shelf › Stay open
  keeps the notch open on the Shelf (off by default).
- **Clipboard**: the texts and images you copied lately; click one to copy it again, or drag it
  out.
- **Send to Phone**: send files and folders from the Shelf, copied texts and images from the
  clipboard, or text you drop on the notch, to any phone. Select what to send, then Send to
  Phone: a QR code appears. Scan it with your phone's camera (phone and Mac on the same Wi-Fi)
  and download everything at once as a zip, or each item on its own, in the phone's browser. No
  app or account; it goes straight from your Mac to the phone, and the link stops working when
  you press Done (or after 5 minutes). Share… opens macOS's share menu (AirDrop, Messages, Mail)
  instead. The first time, macOS may ask whether notchd may accept incoming connections: allow it.
- **Glass theme**: the palette button at the top right switches between Black and Glass (Liquid
  Glass on macOS 26).

On a screen without a notch (an external monitor, or a Mac without one), notchd is a thin line
at the top centre of the screen. On a Mac without a notch, music and the rest show in a small
black pill around that line (Settings › Notch › Show activities); with it off, a working coding
agent sweeps its colours along the line.

## Install

Open Terminal and paste:

```sh
curl -fsSL https://raw.githubusercontent.com/Cloudyy420/notchd/main/install.sh | sh
```

It downloads the latest release, checks it is signed by notchd's developer, puts it in
Applications and opens it. You can read [the script](install.sh) first.

Needs macOS 14 Sonoma or later, on Apple silicon or Intel.

Rather do it by hand? Download `notchd-<version>.zip` from the
[latest release](https://github.com/Cloudyy420/notchd/releases/latest) and follow
"Read Me First.txt" inside.

## Updates

Settings › General › Updates (the gear at the top right of the open notch) says when a new
version is out. Click Install and Restart.

## Permissions

The first time you use them, macOS asks whether notchd may control Spotify or Music (for the
artwork and the buttons) and use Bluetooth (for the devices tab). Click Allow.

## Windows

notchd for Windows is newer and has its own version numbers (releases tagged `windows-v…`).
It is a thin line at the top centre of the screen: hover over it and the bar opens, with the
same pages as on the Mac (music, coding agents, focus, system, devices, shelf, clipboard), Send
to Phone (files from the Shelf; Ctrl+click instead of ⌘-click; Share… opens Windows' Share
panel, for Phone Link or Quick Share; the first time, Windows Firewall asks whether notchd may
accept connections: allow it on private networks), and the Glass theme (frosted, see-through).
With Show activities off, a working coding agent sweeps its colours along the line.

Also on Windows: plugging in a laptop shows the battery level in a small green pill.

Open PowerShell and paste:

```powershell
irm https://raw.githubusercontent.com/Cloudyy420/notchd/main/install.ps1 | iex
```

It downloads the latest Windows release, checks it against the release's checksum, puts it in
`%LOCALAPPDATA%\notchd`, adds notchd to the Start menu and starts it. You can read
[the script](install.ps1) first. To update later: Settings › General › Updates (the gear in the open bar) says when a new version is out; click Install and Restart.

Needs 64-bit Windows 10 or 11. notchd for Windows is a single `notchd.exe` that is not
code-signed, so if you download it by hand from a
[release](https://github.com/Cloudyy420/notchd/releases), SmartScreen may warn (More info ›
Run anyway).

To remove it: Settings › Apps › Installed apps › notchd › Uninstall. It disconnects the coding
agents notchd connected, turns off Open at login and deletes notchd's folder
(`%LOCALAPPDATA%\notchd`, with its tasks and settings) and its Start menu shortcut. notchd
0.1.0 is not in that list: switch off any coding agents in Settings › Coding Agent and Open at
login in Settings › General, right-click the line › Quit notchd, then delete the
`%LOCALAPPDATA%\notchd` folder and the notchd shortcut in the Start menu.

## Remove (Mac)

If you connected Claude Code, Codex, Antigravity or opencode, switch those off in Settings › Coding Agent first. Then
right-click the notch › Quit notchd, and move notchd from Applications to the Bin.
