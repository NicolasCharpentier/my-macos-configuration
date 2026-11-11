# GaragePrep

Status-bar (menu bar) app that preps GarageBand-ready WAVs from YouTube URLs: download, BPM/key detection, downbeat calibration, and a trim so that sample 0 = bar 1 beat 1. Output lands in `~/Music/GaragePrep`.

**Private package** — only available on my own machines (source: `~/Projets/GaragePrep`).

## Why

GarageBand can't align an imported instrumental to its grid by itself: you have to know the BPM, find the first downbeat, and trim the file so the beat starts exactly at bar 1 beat 1. GaragePrep automates that whole prep — paste a YouTube URL, get a WAV that drops onto the GarageBand timeline already on-grid.

## Summoning

Bound in AeroSpace's shortcuts mode: **LALT+, then G** (see `~/.aerospace.toml`, `[mode.shortcuts.binding]`). The binding calls the app's URL scheme:

```bash
open -g "garageprep://summon"
```

This replaced the old `G` binding (Ghostty new window — Ghostty is no longer used). Until GaragePrep ships, the binding is a no-op.

## Installation

Nothing to stow — the binding lives in `home/.aerospace.toml` and the mode-help label in `home/.config/aerospace-mode-labels.toml`, both already managed by this repo. Install the app itself from `~/Projets/GaragePrep` (private); it registers the `garageprep://` URL handler.

The app must be **running** for the binding to summon the panel, so it is started at login by a launchd agent (`~/Library/LaunchAgents/com.azer.garageprep.plist`, installed with `task login-item` in `~/Projets/GaragePrep`). It also restarts on a crash; a deliberate Quit from the menu stays quit until the next login.

## Output

Prepped files are written to `~/Music/GaragePrep`.
