# nexus-greeter

NeXuS login manager — greetd + tuigreet with the full NeXuS session stack.

*meWEwowow — Together Everyone Achieves More*

---

## Sessions

| Session | Stack | Purpose |
|---|---|---|
| **NeXuS TUI** | labwc + foot + tuios | Developer TUI workspace |
| **NeXuS Desktop** | labwc + DankMaterialShell | Riced GUI desktop |
| **NeXuS Terminal** | cage + foot | Minimal kiosk / browser surface |
| **NeXuS tmux** | bare metal tmux | Pure terminal, zero overhead |

## Stack

- **greetd** — minimal login daemon, no PAM bloat
- **tuigreet** — TUI greeter with session selection, Catppuccin theme
- **sway-session-wrapper** — per-compositor renderer hints (Intel Sandy Bridge safe)

## Install

```sh
doas sh install.sh
```

Requires Alpine Linux. Tested on Dell E6520 (Intel Sandy Bridge).

## Hardware Notes

The session wrapper automatically sets `MESA_LOADER_DRIVER_OVERRIDE=crocus` for
labwc and Hyprland sessions on Intel Sandy Bridge hardware (Mesa 23+).
The `i965` classic driver was removed in Mesa 23 — `crocus` is the replacement.

## greetd config

`/etc/greetd/config.toml` — tuigreet on VT2, Catppuccin theme, session wrapper enabled.

## Adding Sessions

Drop a `.desktop` file into `/usr/share/wayland-sessions/`. tuigreet picks it up automatically.
