# m1ddc

CLI to control external monitors over DDC/CI on Apple Silicon Macs (brightness, volume, input source). [GitHub](https://github.com/waydabber/m1ddc)

## Why

The BenQ MA320U is shared between two Macs: the Mac mini on HDMI and the MacBook Pro on USB-C. Switching sources with the monitor's physical button is slow, and BenQ's own app (Display Pilot 2) never exposed input switching here — its MA320U package failed to install, and its self-updater looped. Display Pilot 2 was uninstalled; m1ddc does the job directly over the cable.

## Install

```bash
brew install m1ddc
```

Apple Silicon only. On an Intel Mac, use another DDC tool (e.g. `ddcctl`) and adapt `monitor-input`.

## Usage

**`LALT + RALT + TAB`** (skhd, see `~/.skhdrc`) sends the monitor to the other Mac:

- from the Mac mini → USB-C (MacBook Pro)
- from the MacBook Pro → HDMI (Mac mini)

It calls `~/.local/bin/monitor-input toggle`. The monitor can't report its current input, so the script decides from which Mac it runs (battery = MacBook Pro). It finds the monitor by name in `m1ddc display list` (its index differs from one Mac to the other). `monitor-input hdmi|usbc` also works for an explicit target.

The command still reaches the monitor when that Mac's input is not the one being displayed — so the same shortcut on the other Mac brings it back.

## MA320U input codes

Found by trial — the monitor doesn't report its current input (`get input` returns 0).

| Input | Code |
|---|---|
| HDMI (Mac mini) | 17 |
| USB-C (MacBook Pro) | 18 |

The MCCS standard says 27 for USB-C, but this monitor ignores it. 15, 16, 19 and 26 either do nothing or switch to an empty input (black screen).

Expect ~3 s of black screen on every switch: that's the monitor resyncing, same as with the physical button.
