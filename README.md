# notchd

A small, lean bar that lives around your MacBook's notch. Hover over the notch and it opens.

- **Music**: Spotify, Apple Music, YouTube Music and other players, with artwork, controls and
  seeking. When several apps play, pick which one the notch shows.
- **Claude Code, Codex and Antigravity CLI**: what your sessions are doing, your usage limits
  (Claude Code and Codex), and a light and a sound when one finishes.
- **Focus**: a pomodoro timer, and a task list whose tasks can ring as reminders.
- **System**: CPU and memory with the apps using most of each, and a speed test.
- **Devices**: your Bluetooth devices with their battery levels, and a warning when one runs low.
- **Shelf**: park files in the notch and drag them out later.

On a screen without a notch (an external monitor, or a Mac without one), notchd is a thin line
at the top centre of the screen. On a Mac without a notch, music and the rest show in a small
black pill around that line.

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

## Remove

If you connected Claude Code, Codex or Antigravity, switch those off in Settings › Coding Agent first. Then
right-click the notch › Quit notchd, and move notchd from Applications to the Bin.
