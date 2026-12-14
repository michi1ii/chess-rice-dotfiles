# chess-rice-dotfiles
my rice idea and dotfiles

currently you can replace your .bashrc with my own, but i recently switched to mksh R59 with .mkshrc.

currently this dwl rice is outdated. i have updated my dwl with ipc.patch and completely different rice.

this configuration is latest for DWL main-branch with wlroots0.20.

DWL rice. DWL is open-source and very cross-platform Window Manager(except Microsoft Windows) and fork of DWM for Linux/Unix-like Operating Systems. DWM is X11-only WM, DWL is its Wayland counterpart.

_(Rice including Russian and English keyboard layouts)_

# Dependencies
- install any Display Manager btw, i use SDDM, you can use any other
## DWL
- wlroots0.20
- wayland
- wayland-protocols
- libinput
- base-devel
- libxcb
- xcb-util-wm
- xorg-xwayland
- xdg-desktop-portal
- xdg-desktop-portal-wlr
- wl-clipboard

## Required programs
- kitty
- grim
- slurp
- doas
- fuzzel
- swaybg
- waybar
- wlr-randr
- pipewire
- pipewire-pulse
- wireplumber
- wayfreeze-git (AUR)
- fastfetch

# Build
clone dwl's repo
```
git clone https://codeberg.org/dwl/dwl.git
```
install dependencies and required by rice programs
```
sudo pacman -S doas grim slurp wlroots0.20 wayland wayland-protocols libinput base-devel libxcb xcb-util-wm xorg-xwayland kitty fuzzel swaybg waybar wlr-randr pipewire pipewire-pulse wireplumber xdg-desktop-portal xdg-desktop-portal-wlr fastfetch
systemctl --user enable --now pipewire pipewire-pulse wireplumber
```
clone this repo
```
git clone https://github.com/michi1ii/chess-rice-dotfiles.git
```
copy dwl files
```
cd ~/chess-rice-dotfiles
cp ./config.h ./config.mk ./dwl.c ./dwl.desktop ~/dwl/
```
install yay and wayfreeze-git
```
cd ~
git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si
yay -S wayfreeze-git
```
create doas config and copy .bashrc
```
sudo tee /etc/doas.conf > /dev/null << EOF
permit persist :wheel
EOF
cp ~/chess-rice-dotfiles/bashrc ~/.bashrc
source ~/.bashrc
```
_(now pacman have alias 'apk', systemctl alias 'dinitctl', sudo blocked from direct use, use doas instead, and new prompt. copy your previous .bashrc into other directory before replace.)_
copy wallpaper, and copy configs from repo
```
mkdir ~/Pictures # if don't exist
cp ~/chess-rice-dotfiles/wlp.png ~/Pictures/
cp -r ~/chess-rice-dotfiles/config/* ~/.config/
```
compile dwl
```
cd dwl
make && doas make install
```
install and apply cursors
```
doas mkdir /usr/share/icons && doas mkdir /usr/share/icons/default # if they don't exist
doas cp ~/chess-rice-dotfiles/usr/share/icons/default/index.theme /usr/share/icons/default/index.theme
doas cp -r ~/chess-rice-dotfiles/usr/share/icons/chess /usr/share/icons/
```
# Keybindings
- MODKEY = Win/Super/Meta
- MODKEY + Shift + Enter = opens kitty
- Print = Screenshot Selected Zone and putting it into clipboard
- MODKEY + b = opens fuzzel
- MODKEY + j/l = resize windows
- MODKEY + Enter = swap windows
- MODKEY + Shift + F = Tile Window
- MODKEY + t = Tile layout
- MODKEY + m = Monocle Layout
- RIGHT_CONTROL = Changing keyboard layout
- MODKEY + Shift + Q = Quit DWL

# !!!WARNING!!!
Don't forget to configure your monitors through `monres[]` in `~/dwl/config.h` and wlr-randr options through `~/.config/dwl/autostart.sh`

## Enjoy my rice!

Do not blame me — this is my own rice, running on the linux-lts kernel, and it works perfectly.
If you encounter any problems, ask an AI or a Linux-savvy friend — but be careful.

Love ya!

_(If you got Linux yesterday, feel free to move along: DWL/DWM are advanced-user-only,
because the config is plain C and you build it from source.)_
