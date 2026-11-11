# JankyBorders

Lightweight window border utility for macOS. [GitHub](https://github.com/FelixKratz/JankyBorders)

## Why

With a tiling window manager, it's not always obvious which window is focused. JankyBorders adds a visible border around the active window so you can instantly tell where your focus is.

## Config

Lives in `~/.config/borders/bordersrc`. Started automatically by AeroSpace via `after-startup-command` in the AeroSpace config.

Jauge est en liste noire (`blacklist="Jauge"`) : sa bande, accrochée sous la fenêtre Claude, passe devant elle quand une de ses bulles est ouverte, et le contour de fenêtre inactive y traçait une ligne grise.
