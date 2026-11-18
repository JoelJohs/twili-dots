# twili-dots

Configuración declarativa del entorno **Hyprland** para Twili: Lua nativo (`hyprland.lua`), atajos, reglas, shaders, Kitty, `skwd-wall`, `twili/cli.json`, unidades `systemd --user` y manifiesto `packages.toml`.

## Despliegue

No edites archivos en `~/.config/` a mano; declara cambios aquí y sincroniza con:

```bash
~/.local/bin/twili update
```

Para validar sintaxis Lua y el manifiesto antes de commitear:

```bash
luac -p hyprland/hyprland.lua hyprland/*/*.lua hyprland/*/*/*.lua
python3 -c 'import tomllib; tomllib.load(open("packages.toml", "rb"))'
```

## Estructura

- `packages.toml`: paquetes `pacman`/AUR, servicios `systemd --user`, mapeo de dotfiles y directorios XDG.
- `hyprland/`: configuración modular en Lua (`core/`, `ui/`, `binds/`, `rules/`, `scheme/`, `shaders/`, `hyprlock.conf`).
- `twili/cli.json`: reglas de `twili toggle` (`communication`, `music`, `sysmon`) y `twili resizer --daemon`.
- `systemd/user/`: `twili-shell.service`, `twili-wallpaper-guard.service` y `twili-resizer.service`.
- `kitty/`, `skwd-wall/`, `uwsm/`, `gamemode/`, `mangohud/`, `retroarch/`, `networkmanager/`: configs por componente.
- `docs/system_tuning/`: perfiles de referencia para `zram-generator` y `sysctl`.
