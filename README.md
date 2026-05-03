# Untethered Hypr 🌑

A fully **dark**, batteries-included Hyprland rice for **CachyOS** (works on any Arch-based distro).

## What's inside

| Tool | What it does |
|---|---|
| **Hyprland** | Animated, rounded, blurred, gapped WM |
| **Waybar** | Top bar: workspaces, window, MPRIS music, cpu/mem/net/bt/vol/bat, quick-toggle, clock |
| **Rofi** | Blurred dark app launcher + run menu + clipboard history |
| **SwayNC** | Notifications **+ slide-out Quick Settings panel** (wifi, bt, dnd, mic, vol, brightness, media, night-light, power) |
| **Kitty** | Terminal, JetBrainsMono Nerd Font, 88% blurred |
| **wlogout** | Stylish power menu |
| **hyprlock + hypridle** | Dark blurred lock screen + auto-lock/suspend |
| **swww** | Wallpaper daemon w/ smooth transitions |
| **cava** | Audio visualizer (`cava` in any terminal) |
| **btop** | Tokyo-Night system monitor (`SUPER+T`) |
| **fastfetch** | System info on terminal start |
| **starship** | Pretty shell prompt |
| **GTK 3/4 + Qt** | Tokyo-Night dark theme + Papirus icons |
| **playerctl + MPD** | Music playback / control |

Everything is themed with one palette (`~/.config/hypr/colors.conf`) — change the accent and the whole rice follows.

---

## ⚡ One-line install

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/justvicky1555/untetheredhypr/main/install.sh)
```

That's literally it. The script is **self-bootstrapping** — it'll clone the repo, install every package (paru auto-installed if missing), back up your old configs to `~/.config-backup-<timestamp>`, copy the new ones in, set GTK/Qt to dark, enable services, and tell you what to do next.

### Manual

```bash
git clone https://github.com/justvicky1555/untetheredhypr.git
cd untetheredhypr && chmod +x install.sh && ./install.sh
```

After install: log out, pick **Hyprland** session, log back in. Drop a wallpaper at `~/Pictures/Wallpapers/wall.jpg`.

---

## 🎮 Keybinds

| Keys | Action |
|---|---|
| `SUPER + Return` | Kitty terminal |
| `SUPER + D` | Rofi app launcher |
| `SUPER + R` | Run command |
| `SUPER + E` | Thunar file manager |
| `SUPER + B` | Firefox |
| `SUPER + T` | btop (system monitor) |
| `SUPER + X` | Clipboard history |
| `SUPER + Q` | Close window |
| `SUPER + F` | Fullscreen |
| `SUPER + V` | Toggle floating |
| `SUPER + L` | Lock (hyprlock) |
| `SUPER + N` | Toggle Quick Settings panel |
| `SUPER + SHIFT + E` | Power menu |
| `SUPER + SHIFT + W` | Random wallpaper |
| `SUPER + SHIFT + C` | Color picker |
| `Print` | Region screenshot → file + clipboard |
| `SUPER + Print` | Full screenshot |
| `SUPER + 1..9` | Switch workspace |
| `SUPER + SHIFT + 1..9` | Move window to workspace |
| `XF86 media keys` | Volume / brightness / play-pause |

---

## 🎨 Theme

Tokyo-Night dark — bg `#1a1b26`, surface `#24283b`, fg `#c0caf5`, accent gradient `#7aa2f7 → #bb9af7`.

To recolor: edit `~/.config/hypr/colors.conf`, `~/.config/waybar/style.css`, `~/.config/rofi/config.rasi`, and the matching CSS files. Or fork the repo and rebrand.

MIT — use, fork, share. ⭐ on GitHub if it slaps.
