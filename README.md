# spacebound

A prototype for an NES-style, EarthBound-like top-down RPG. It tests whether the full game could be built in a month. See [docs/design.md](docs/design.md) for the goals and design notes.

## Layout

```
spacebound/
    godot/     the Godot project (open godot/project.godot)
    docs/      design notes
    assets/    source art (Aseprite files), not imported by Godot
```

## Running

- Godot 4.7 (GL Compatibility renderer).
- Open `godot/project.godot` and press Play. The main scene is `game.tscn`.
- Controls: WASD or arrow keys to move, Enter to open the action menu, 1–3 to use hotbar tools.

## Standards

Code follows the Godot and GDScript standards in `D:\royal-git\dev-standards\godot\`.

## Status

Prototype, on hold. Working: movement, the action menu (talk, check, fight, bag), dialogue with choices, and the tool hotbar. Not built yet: title menu (save slots, name entry), intro cutscene, battle scene, save system, and the Equip and Drop actions.
