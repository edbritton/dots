# Window Spacing

Bar widget for Omarchy that controls Hyprland window appearance:

- **Corner style** — a 4-stop slider: **Off** (no rounding), **Circle** (radius 10, power 2.0), **Squircle** (radius 10, power 4.0), **macOS** (radius 10, power 5.0). The radius stays 10 on every "on" position; the power sets the curve (`decoration:rounding_power`), with 5.0 approximating Apple's continuous corners.
- **Window padding** — per-edge spacing between windows and the screen (`general:gaps_out`, CSS order via `{ top, right, bottom, left }`).
- **Gaps between windows** — `general:gaps_in`.
- **Internal fullscreen apps** — a list of window classes (regex, RE2) plus a master toggle. For each class the widget installs `fullscreen_state "2 0"` so Hyprland enters *internal* fullscreen instead of the whole screen — great for YouTube-style HTML5 fullscreen, which then fills the window rather than the monitor.

## How it works

Changes apply instantly through `hyprctl eval`. For persistence, the settings
are also written to
`~/.local/state/omarchy/toggles/hypr/ted-window-spacing.lua` — a directory
Omarchy fully re-evaluates on every `hyprctl reload`. So any reload keeps your
padding/gaps/corner style (the no-gaps gaps toggle, theme switches, etc.),
because the file sorts before `window-no-gaps.lua`.

The internal-fullscreen rules are only meaningful as part of that toggles file,
so adding/removing classes or flipping the master toggle rewrites the file and
runs `hyprctl reload` (adding an anonymous window rule via `eval` would leave a
stale rule behind on removal). Rules apply from the window's next fullscreen
transition; a window that is already fullscreen won't change until it exits.

UI state lives in `~/.local/state/omarchy/ted.window-spacing/settings.json`.

> Note: Hyprland 0.55+ requires `hyprctl eval` (keyword is disabled for these options).

## Install

Clone or symlink this directory into your plugins folder and add it to the
bar in `~/.config/omarchy/shell.json`:

```json
{ "bar": { "layout": { "right": [ { "id": "ted.window-spacing" } ] } } }
```

Saving `shell.json` reloads the bar automatically.