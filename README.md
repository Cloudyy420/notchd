<p align="center">
  <img src=".github/readme/banner.webp" width="100%" alt="notchd. Put your notch to work. A free, native notch bar for Mac and Windows.">
</p>

<h1 align="center">notchd</h1>

<p align="center">
  notchd turns the MacBook's notch into a small bar. Hover over the notch and it opens:<br>
  music, your coding agents, a pomodoro and tasks, system stats, Bluetooth batteries,<br>
  a file Shelf, clipboard history and Send to Phone.
</p>

<p align="center">
  On a screen without a notch, and on every Windows PC, it's a thin line<br>
  at the top centre of the screen that opens the same way.
</p>

<p align="center">
  <b>No Electron. No web views. Nothing running in the background.</b><br>
  Asleep until you hover. Free for Mac and Windows.
</p>

<p align="center">
  <a href="#free-one-line-to-install">Install</a> ·
  <a href="#your-music-in-the-notch">Music</a> ·
  <a href="#know-what-your-agents-are-doing">Coding agents</a> ·
  <a href="#to-your-phone-in-one-scan">Send to Phone</a> ·
  <a href="#park-it-in-the-notch">Shelf + Clipboard</a> ·
  <a href="#asleep-until-you-hover">Under the hood</a> ·
  <a href="#private-by-design">Privacy</a> ·
  <a href="https://github.com/Cloudyy420/notchd/releases">Releases</a>
</p>

<br>
<p align="center"><img src=".github/readme/label-install.png" width="420" alt=""></p>

## Free. One line to install.

### Mac

Open Terminal and paste:

```sh
curl -fsSL https://raw.githubusercontent.com/Cloudyy420/notchd/main/install.sh | sh
```

It downloads the latest release, checks it is signed by notchd's developer, puts it in
Applications and opens it. You can read [the script](install.sh) first.

Needs macOS 14 Sonoma or later, on Apple silicon or Intel.

<details>
<summary>Rather do it by hand?</summary>
<br>

Download [`notchd.zip`](https://github.com/Cloudyy420/notchd/releases/latest/download/notchd.zip)
from the [latest release](https://github.com/Cloudyy420/notchd/releases/latest) and follow
"Read Me First.txt" inside.

notchd is signed, but it is not notarized. So a downloaded zip needs one trip to
System Settings › Privacy & Security › Open Anyway the first time. The Terminal line avoids this.

</details>

### Windows

Open PowerShell and paste:

```powershell
irm https://raw.githubusercontent.com/Cloudyy420/notchd/main/install.ps1 | iex
```

It downloads the latest Windows release, checks it against the release's checksum, puts it in
`%LOCALAPPDATA%\notchd`, adds notchd to the Start menu and starts it. You can read
[the script](install.ps1) first.

Needs 64-bit Windows 10 or 11.

<details>
<summary>Rather do it by hand?</summary>
<br>

Download `notchd-<version>-windows-x64.exe` from the newest `windows-v…`
[release](https://github.com/Cloudyy420/notchd/releases).

notchd for Windows is a single `notchd.exe` that is not code-signed, so SmartScreen may warn:
More info › Run anyway.

</details>

<br>
<p align="center"><img src=".github/readme/label-music.png" width="420" alt=""></p>

## Your music, in the notch.

<p align="center">
  <img src=".github/readme/music.webp" width="100%" alt="notchd's Now tab on a Mac: album artwork, the song Midnight Drive by Neon Coast, a progress bar at 1:23 of 3:34, previous, play and next buttons, and a row of three players to pick from.">
</p>

The Now tab shows what's playing, with artwork, play and pause, skip and seeking.

- **Many players.** Spotify, Apple Music, YouTube Music and other players.
- **You choose.** When several apps play, you pick which one the notch shows.
- **Visible while closed.** While music plays, the closed notch shows the artwork on its left
  and moving bars on its right.

<br>
<p align="center"><img src=".github/readme/label-agents.png" width="420" alt=""></p>

## Know what your agents are doing.

<p align="center">
  <img src=".github/readme/agents.webp" width="100%" alt="notchd's coding agent tab on a Mac: two sessions, acme-web editing and mobile-app idle, beside usage bars for the 5-hour limit at 34% and the weekly limit at 12%, each with its reset time.">
</p>

notchd follows your Claude Code, Codex, Antigravity CLI and opencode sessions. A spinner sits
beside the closed notch while one is working.

- **Limits in view.** Usage limits for Claude Code and Codex. For opencode: how full the
  context is, the cost, and any limit reached.
- **You'll know when it's done.** When a session finishes, a light sweeps its colours along the
  notch and a sound plays.
- **On and off in one place.** Connect an agent in Settings › Coding Agent; switch it off there
  to disconnect.

<br>
<p align="center"><img src=".github/readme/label-send.png" width="420" alt=""></p>

## To your phone, in one scan.

Select what to send and press Send to Phone. A QR code appears: scan it with the phone's
camera, with phone and computer on the same Wi-Fi.

- **What you can send.** Files and folders from the Shelf, copied texts and images from the
  clipboard, or text dropped on the notch.
- **No app, no account, no cloud.** It goes straight from your computer to the phone. The link
  stops working when you press Done, or after 5 minutes.
- **All at once, or one by one.** In the phone's browser, download everything at once as a zip,
  or each item on its own. Folders arrive zipped.
- **Or share it.** Share… opens the system share menu instead: AirDrop, Messages and Mail on
  Mac; Phone Link and Quick Share on Windows.

<br>
<p align="center"><img src=".github/readme/label-park.png" width="420" alt=""></p>

## Park it in the notch.

<p align="center">
  <img src=".github/readme/shelf-clipboard.webp" width="100%" alt="Two notchd tabs on a Mac. The Shelf: five files, two of them selected, with Send to Phone, Remove and Deselect. The Clipboard: four cards, three with copied text and one with a copied image.">
</p>

Park files in the notch and drag them out later. The Clipboard keeps the texts and images you
copied lately.

- **Several at once.** Select with click, ⌘-click, ⇧-click or Select all (Ctrl on Windows),
  then send, remove or drag them together.
- **Copy it again.** Click a copied text or image to copy it again, or drag it out.
- **Secrets stay out.** Copies that password managers mark as secret are never kept.
- **Stay open.** Settings › Shelf › Stay open keeps the notch open on the Shelf. It's off by
  default.

<br>
<p align="center"><img src=".github/readme/label-more.png" width="420" alt=""></p>

## Small things, done properly.

<p align="center">
  <img src=".github/readme/focus-devices.webp" width="100%" alt="Two notchd tabs on a Mac. Focus: a pomodoro at 25:00 beside a task list, one task with a reminder time and one done. Devices: Bluetooth devices with their battery levels, one of them low at 12% and shown in orange.">
</p>

| | |
|---|---|
| **Focus** | A pomodoro timer, and a task list whose tasks can ring as reminders. Drag a task to reorder it. |
| **System** | CPU and memory, with the apps using the most of each, and a speed test when you ask for one. |
| **Devices** | Your Bluetooth devices with their battery levels, and a warning when one runs low. |
| **Glass theme** | The palette button switches between Black and Glass. On macOS 26 that's Liquid Glass; on Windows it's frosted and see-through. |
| **Any screen** | Without a notch, notchd is a thin line at the top centre of the screen. “Show activities” puts music and the rest in a small pill around it (on Mac: Settings › Notch › Show activities). With that off, a working agent sweeps its colours along the line. |
| **Discreet mode** · Mac | ⌃⌥⌘N or right-click › Discreet. The notch goes quiet for movies; only alarms, low battery and an agent finishing still show. |
| **Updates built in** | Settings › General › Updates says when a new version is out. Click Install and Restart. |
| **Charging pill** · Windows | Plugging in a laptop shows the battery level in a small green pill. |

<sub>For developers, on Mac: a Git account per repo, for people logged in to several GitHub accounts with <code>gh</code>.</sub>

<br>
<p align="center"><img src=".github/readme/label-hood.png" width="420" alt=""></p>

## Asleep until you hover.

No Electron. No web views. Nothing running in the background. notchd is native and has no
dependencies, and these are its numbers.

| | Mac (0.10) | Windows (0.3.0) |
|---|---|---|
| CPU while idle (closed) | **0.0%** | **0 ms** in 30 s |
| Wakeups while idle | **0** | **0** in 30 s |
| Memory | about **25 MB** (measured 24–27 MB) | about **6–8 MB** private working set |
| Download | **2.3 MB** zip (Apple silicon + Intel in one) | **1.6 MB** single .exe |
| Built with | Swift, AppKit, Core Animation. No SwiftUI, no frameworks | Rust, Win32, DirectComposition |
| Needs | macOS 14 Sonoma or later | 64-bit Windows 10 or 11 |

Why it's this lean:

- **Event-driven.** Nothing runs on a timer while the notch is closed.
- **Capped at 15 fps.** Anything that animates is capped at 15 fps, and stops when it isn't
  seen, in Low Power Mode and with Reduce Motion.
- **The mask moves, not the window.** It animates the shape's mask, not the window.

<br>
<p align="center"><img src=".github/readme/label-privacy.png" width="420" alt=""></p>

## Private by design.

No account, and nothing leaves your computer unless you ask it to.

- **The basics.** No account, no sign-in, no ads, and no analytics or telemetry in the app.
- **The network** is used only for these, each on request:
  - **Update check:** GitHub's release API, when Settings opens or Install is pressed.
  - **Speed test:** only when you press it. On Mac it's Apple's built-in `networkQuality`; on
    Windows, Cloudflare's speed test.
  - **Send to Phone:** it serves only on your local network, only while its QR code shows. Each
    link carries a random 128-bit token and stops working on Done or after 5 minutes.
- **Clipboard history** lives in memory only, is never written to disk, and is gone when notchd
  quits. Secret copies from password managers are never kept.
- **Coding agents** talk to notchd over a local socket (Mac) or a named pipe (Windows); nothing
  is sent anywhere. opencode is read from its local database, with no credentials stored.

<br>
<p align="center"><img src=".github/readme/label-know.png" width="420" alt=""></p>

## Good to know

### Permissions

The first time you use them, macOS asks whether notchd may control Spotify or Music (for the
artwork and the buttons) and use Bluetooth (for the Devices tab). Click Allow.

The first Send to Phone asks whether notchd may accept incoming connections: allow it. On
Windows that question comes from Windows Firewall: allow it on private networks.

### Updates

Settings › General › Updates (the gear at the top right of the open bar) says when a new
version is out. Click Install and Restart.

### Remove

**Mac.** If you connected Claude Code, Codex, Antigravity or opencode, switch those off in
Settings › Coding Agent first. Then right-click the notch › Quit notchd, and move notchd from
Applications to the Bin.

**Windows.** Settings › Apps › Installed apps › notchd › Uninstall. It disconnects the coding
agents notchd connected, turns off Open at login and deletes notchd's folder
(`%LOCALAPPDATA%\notchd`, with its tasks and settings) and its Start menu shortcut.

<details>
<summary>Removing notchd for Windows 0.1.0</summary>
<br>

notchd 0.1.0 is not in the Installed apps list. Switch off any coding agents in Settings ›
Coding Agent and Open at login in Settings › General, right-click the line › Quit notchd, then
delete the `%LOCALAPPDATA%\notchd` folder and the notchd shortcut in the Start menu.

</details>

### Releases

Mac releases are tagged `v0.10`, `v0.9`, and so on. notchd for Windows is newer and has its own
version numbers, tagged `windows-v0.3.0` and so on. Both are on the
[releases page](https://github.com/Cloudyy420/notchd/releases).

<br>

<p align="center">
  <sub>notchd is free. This repository holds its releases and install scripts.<br>
  Made by <a href="https://github.com/Cloudyy420">Cloudyy420</a>.</sub>
</p>
