# Salon

Mac app for sharing a window or the entire screen on the Philips TV in the living room.

## Installation

Install the app at `~/Applications/Salon.app`. Stow manages the AeroSpace shortcut and the [Spotspaces](about-10-spotspaces.md) label. The app is installed separately.

## Usage

Press **Left Option + comma** on the French AZERTY keyboard to open the Spotspaces shortcuts menu. Release both keys, then press **T** and choose the window or screen to share.

[skhd](about-05-skhd.md) enters AeroSpace's `shortcuts` mode. The `t` binding in `~/.aerospace.toml` returns to `main` and runs the following command.

```bash
open "$HOME/Applications/Salon.app"
```
