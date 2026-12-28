# screenshot-paste

Permet de coller dans le Finder (Cmd+V) une capture envoyée au presse-papiers.
Le Finder ne colle que des fichiers : quand le presse-papiers ne contient qu'une
image, l'agent y ajoute un PNG (`~/Library/Caches/screenshot-paste/`, purgé après
7 jours). L'image reste collable dans les autres apps.

Cela vaut pour toute image « nue », pas seulement les captures d'écran.

## Installation

```bash
stow -d <repo-root>/home -t ~ .
<repo-root>/scripts/screenshot-paste/install.sh
```

Relancer `install.sh` après une modification de `scripts/screenshot-paste/main.swift`.

## Arrêter

```bash
launchctl bootout gui/$(id -u)/com.azer.screenshot-paste
```
