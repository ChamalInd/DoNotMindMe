# DoNotMindMe

A simple top-down stealth shooter made with Godot, developed for a Godot course. Sneak past the guards, collect every pill and reach the exit as fast as you can.

## Screenshots


| Gameplay | Chase | Game over |
|:---:|:---:|:---:|
| ![Gameplay](screenshots/gameplay.png) | ![Chase](screenshots/chase.png) | ![Game over](screenshots/game_over.png) |

## Features

- Guards that patrol set routes
- Field-of-view detection, followed by chasing and searching
- Guards that shoot at you while chasing
- Pills to collect before the exit appears
- Pill counter and timer
- Sound effects

## Controls

| Input | Action |
|---|---|
| W / A / S / D | Move |
| R | Restart the level |

## Getting started

You need [Godot 4.8](https://godotengine.org/download).

```bash
git clone https://github.com/ChamalInd/DoNotMindMe.git
```

1. Open Godot and click **Import**.
2. Select `project.godot` in the `DoNotMindMe` folder.
3. Press **F5** to run the game.

## How to play

Collect all the pills while staying out of the guards' sight. A guard that spots you gives chase and opens fire, and searches for you if it loses sight of you. Once you have every pill, the exit appears. The run ends if you reach the exit, get shot or touch a guard. Press R to try again.

## Project structure

```
DoNotMindMe/
├── assets/      # Fonts, images, sprite sheets and sounds
├── globals/     # Autoload: signal hub
├── resources/   # Tile sets and label settings
└── scenes/      # Game scenes and their scripts
```

## Credits

- [512 Sound Effects (8-bit style)](https://opengameart.org/content/512-sound-effects-8-bit-style)
- [Soundimage](https://soundimage.org/)
- [Pirate Pack](https://kenney.nl/assets/pirate-pack) by Kenney
- [Top-down Shooter](https://kenney.nl/assets/top-down-shooter) by Kenney
- [Light Masks](https://kenney.nl/assets/light-masks) by Kenney
