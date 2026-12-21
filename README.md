# spacebound

A prototype for an NES-style, EarthBound-like top-down RPG, made with Godot 4.7. It tests whether
the full game could be built in a month: if the core loop comes together in about a day, the rest
is content. See [docs/design.md](docs/design.md) for the goals and design notes.

| | |
| --- | --- |
| ![The action menu, facing a slice of pizza](docs/screenshots/action_menu.png) | ![Talking to a slice of pizza](docs/screenshots/dialogue.png) |
| The action menu | Talk to anything, even your food |

## What works

- **Movement** in eight directions, with a camera that follows the player.
- **The action menu:** Talk, Check, Fight and Bag act on whatever is in front of you. Every entity
  can be talked to, checked and fought, and you get a default line when nothing is there (see
  [docs/entities.md](docs/entities.md)).
- **The bag:** items you pick up can be used (eaten) or given.
- **Dialogue** with typewriter text and choices.
- **A tool hotbar:** soap, hair clippers and a toaster, each with its own reactions.
- **A quest:** collect the three special pizzas.

The main scene loads a small test map with one pizza. A bigger map with the special pizzas, the trash
can, rats and the characters is in `godot/world/world.tscn`.

## Status

Prototype, on hold. Not built yet: the title menu (save slots, name entry), the intro cutscene, the
battle scene, the save system, and the Equip and Drop actions.

## Running

- Godot 4.7 (GL Compatibility renderer).
- Open `godot/project.godot` and press Play. The main scene is `game.tscn`.

### Controls

| Action | Keys |
| --- | --- |
| Move | WASD or arrow keys |
| Open the action menu, confirm | Enter |
| Move through menus | Arrow keys |
| Use a hotbar tool | 1, 2, 3 |

## Layout

```
spacebound/
    godot/     the Godot project (open godot/project.godot)
    docs/      design notes and README screenshots
    assets/    source art (Aseprite files), not imported by Godot
```

## Standards

Code follows the Godot and GDScript standards in
[RoyalPizza/dev-standards](https://github.com/RoyalPizza/dev-standards).

## Credits

Font: [Pixeled](https://www.dafont.com/pixeled.font).
