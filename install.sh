#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────
#  Untethered Hypr — one-shot installer
#  Works via:   bash <(curl -fsSL .../install.sh)
#  or locally:  ./install.sh
# ─────────────────────────────────────────────────────────────
set -e

REPO_URL="https://github.com/justvicky1555/untetheredhypr.git"
REPO_RAW="https://raw.githubusercontent.com/justvicky1555/untetheredhypr/main"

C='\033[1;36m'; G='\033[1;32m'; Y='\033[1;33m'; R='\033[1;31m'; N='\033[0m'
say(){ echo -e "${C}::${N} $1"; }
ok(){  echo -e "${G}✔${N} $1"; }
warn(){ echo -e "${Y}!${N} $1"; }
die(){ echo -e "${R}✖ $1${N}"; exit 1; }

[ "$EUID" -eq 0 ] && die "Run as a normal user, not root."

# ── 0. self-bootstrap if running via curl|bash ────────────────
if [ ! -d "$(dirname "$0")/hypr" ] || [ ! -f "$(dirname "$0")/waybar/config" ]; then
  say "Bootstrapping: cloning repo..."
  command -v git >/dev/null || sudo pacman -S --needed --noconfirm git
  TMP="$(mktemp -d)"
  git clone --depth 1 "$REPO_URL" "$TMP/untetheredhypr"
  exec bash "$TMP/untetheredhypr/install.sh" "$@"
fi

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
CFG="$HOME/.config"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP="$HOME/.config-backup-$STAMP"

# ── 1. packages ───────────────────────────────────────────────
PKGS=(
  # Hyprland stack
  hyprland hyprlock hypridle hyprpicker hyprcursor xdg-desktop-portal-hyprland
  # Bar / launcher / notifications
  waybar rofi-wayland kitty swaync wlogout
  # Wallpaper / lock / portals
  swww qt5-wayland qt6-wayland
  # Audio / brightness / network / bluetooth
  pipewire pipewire-pulse wireplumber pavucontrol pamixer brightnessctl
  networkmanager network-manager-applet bluez bluez-utils blueman
  # Screenshots / clipboard
  grim slurp wl-clipboard cliphist jq socat
  # Fonts + icons
  ttf-jetbrains-mono-nerd noto-fonts noto-fonts-emoji noto-fonts-cjk
  ttf-font-awesome papirus-icon-theme
  # File mgr + polkit
  thunar thunar-archive-plugin polkit-kde-agent
  # Eye-candy / extras
  cava btop fastfetch starship mpd mpc playerctl
  # Theming
  qt6ct kvantum nwg-look
)

# AUR helper
if ! command -v paru &>/dev/null && ! command -v yay &>/dev/null; then
  say "Installing paru (AUR helper)..."
  sudo pacman -S --needed --noconfirm base-devel git
  tmp=$(mktemp -d); git clone https://aur.archlinux.org/paru-bin.git "$tmp/paru"
  (cd "$tmp/paru" && makepkg -si --noconfirm)
fi
AUR=$(command -v paru || command -v yay)

say "Installing packages (this can take a minute)..."
sudo pacman -S --needed --noconfirm "${PKGS[@]}" || warn "some pacman packages failed"
$AUR -S --needed --noconfirm hyprshot tokyonight-gtk-theme-git 2>/dev/null || warn "AUR extras skipped"

# ── 2. backup old configs ─────────────────────────────────────
mkdir -p "$BACKUP"
for d in hypr waybar rofi kitty swaync wlogout cava btop fastfetch starship.toml gtk-3.0 gtk-4.0; do
  [ -e "$CFG/$d" ] && { say "Backing up $d -> $BACKUP/"; mv "$CFG/$d" "$BACKUP/" 2>/dev/null || true; }
done
ok "Backups in $BACKUP"

# ── 3. install configs ────────────────────────────────────────
mkdir -p "$CFG" "$HOME/.local/bin" "$HOME/Pictures/Wallpapers" "$HOME/Pictures/Screenshots"
for d in hypr waybar rofi kitty swaync wlogout cava btop fastfetch; do
  [ -d "$REPO_DIR/$d" ] && cp -r "$REPO_DIR/$d" "$CFG/"
done
[ -f "$REPO_DIR/starship/starship.toml" ] && cp "$REPO_DIR/starship/starship.toml" "$CFG/starship.toml"
cp -r "$REPO_DIR/scripts/." "$HOME/.local/bin/"
chmod +x "$HOME/.local/bin/"*.sh "$CFG/hypr/scripts/"*.sh 2>/dev/null || true

# ── 4. GTK / Qt dark theme ────────────────────────────────────
mkdir -p "$CFG/gtk-3.0" "$CFG/gtk-4.0"
cat > "$CFG/gtk-3.0/settings.ini" <<'EOF'
[Settings]
gtk-theme-name=Tokyonight-Dark
gtk-icon-theme-name=Papirus-Dark
gtk-cursor-theme-name=Adwaita
gtk-font-name=JetBrainsMono Nerd Font 11
gtk-application-prefer-dark-theme=1
EOF
cp "$CFG/gtk-3.0/settings.ini" "$CFG/gtk-4.0/settings.ini"
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark' 2>/dev/null || true
gsettings set org.gnome.desktop.interface gtk-theme 'Tokyonight-Dark' 2>/dev/null || true

# ── 5. shell prompt ───────────────────────────────────────────
if ! grep -q 'starship init' "$HOME/.bashrc" 2>/dev/null; then
  echo 'eval "$(starship init bash)"' >> "$HOME/.bashrc"
fi

# ── 6. services ───────────────────────────────────────────────
say "Enabling services..."
systemctl --user enable --now hypridle.service 2>/dev/null || true
systemctl --user enable --now mpd.service       2>/dev/null || true
sudo systemctl enable --now bluetooth.service NetworkManager.service 2>/dev/null || true

# ── 7. wallpaper hint ─────────────────────────────────────────
if [ ! -f "$HOME/Pictures/Wallpapers/wall.jpg" ]; then
  warn "No wallpaper found at ~/Pictures/Wallpapers/wall.jpg"
  warn "Drop any image there (jpg/png) — or edit ~/.config/hypr/hyprland.conf"
fi

ok "Done!"
cat <<EOF

${G}╭──────────────────────────────────────────────╮
│   Untethered Hypr installed successfully     │
╰──────────────────────────────────────────────╯${N}

Next:
  1. Put a wallpaper at  ~/Pictures/Wallpapers/wall.jpg
  2. Log out → pick the ${C}Hyprland${N} session at your login screen
  3. SUPER+D = launcher · SUPER+Return = terminal · SUPER+N = quick settings
  4. SUPER+SHIFT+E = power menu · SUPER+L = lock

Old configs backed up in: ${Y}$BACKUP${N}
EOF
