# dotfiles

My CachyOS dotfiles (niri, Noctalia, fish), managed with [chezmoi](https://www.chezmoi.io/).
Public repo, zero secrets inside. Restore is one command; see below.

## Restore on a fresh CachyOS install

```sh
sudo pacman -Syu --needed git chezmoi
chezmoi init --apply DarulQutni-Q
```

That clones this repo, applies every config, and runs the one-time package
install (`pkglist.txt` native, then `pkglist-aur.txt` via paru/yay, bootstrapped
if missing). Then, manually:

1. `chsh -s /usr/bin/fish` (make fish the login shell).
2. Create the local secret files (never tracked, mode 600):
   - `~/.config/fish/conf.d/local.fish` — fish-only secrets
   - `~/.shell-local` — secrets buat bash
   - `~/.gitconfig.local` — your real git email (`[user] email = ...`)
   The tracked shell rc files source these if they exist, so a fresh machine
   works fine without them.
3. Re-authenticate rclone (`rclone config`) for the GDrive mount, and
   re-download the large standalone binaries in `~/.local/bin` (they are not
   tracked here). Re-do Noctalia GUI tweaks (they live in
   `~/.local/state/noctalia/settings.toml`, intentionally not tracked).

## What is tracked

- Shell: fish (`config.fish`, `functions/`, `conf.d/`), `.bashrc`, `starship.toml`
- CLI tools: fastfetch, cava, lazygit, lazydocker, mpv, zathura, wallust, zed, khal, keepassxc, swappy, shelly, gh (`config.yml` only), autostart, environment.d, nirimod (`settings.json` only), obs-studio (theme only), flags (`chrome-flags.conf`, `code-flags.conf`, `chromium-flags.conf`)
- Themes only (config-nya hilang bareng `~/dotfriedrice`): bat, btop, fzf, walker
- Launcher & lock: vicinae, gtklock, scripts
- Compositor: niri (`config.kdl`, `noctalia.kdl`, `cfg/` fragments)
- Desktop shell: Noctalia (`config.toml`, `settings.json`, `colors.json`,
  `colorschemes/`, `plugins.json`, `user-templates.toml`)
- Terminals: ghostty (`config.ghostty` + `themes/noctalia`), kitty (`kitty.conf` + `themes/`), foot, alacritty, fuzzel
- Editor/tools: nvim, tmux (`themes/` only), mise, yazi,
  zellij, `.gitconfig`
- Appearance: gtk-3.0/gtk-4.0 `settings.ini` + Noctalia css, qt5ct, qt6ct,
  `mimeapps.list`, `user-dirs.dirs`
- Systemd user units: gtklock, prism-discord-rpc, rclone-gdrive, bitchord-addon
- Small hand-written scripts in `.local/bin/`
- `pkglist.txt` (411 native packages) + `pkglist-aur.txt` (48 AUR packages),
  regenerated with `pacman -Qqen` / `pacman -Qqem`

## What is NOT tracked (on purpose)

- Secrets: API keys, tokens, SSH/GPG private keys, `.env`, rclone config.
  They live in the untracked local files above, or are re-created after restore.
- Bloat: browser profiles, `.cache/`, `.local/share/` (except this repo),
  Steam/Flatpak data, `~/Downloads`.
- Machine state: `~/.local/state/noctalia/` (GUI overrides that would silently
  beat the tracked Noctalia config), backup files (`*.backup*`, `*.bak`),
  tmux/kitty plugin checkouts (reinstalled by their own managers), theme
  asset SVGs (they come with the theme package), the Typewriter Variable font
  files in kitty (install the font package instead).
- Dead links: ghostty's main `config`, tmux's `tmux.conf`/`theme.conf` and the
  wallpaper image were symlinks into `~/dotfriedrice`, which no longer exists,
  so they are not in this repo. Recreate them after restore if needed.
- Notes: `niri/cfg/display.kdl` is tuned for this laptop's panel (eDP-1,
  1920x1200). Adjust it on different hardware.

## Everyday use

```sh
chezmoi diff      # what would change
chezmoi apply     # apply it
chezmoi add ~/.config/fish/config.fish   # track a changed file
chezmoi edit ~/.config/niri/config.kdl   # edit via chezmoi
chezmoi update    # pull latest + apply
```

- Config yang hilang bareng `~/dotfriedrice` (symlink mati, nggak ada yang bisa di-backup): bat, btop, fzf, walker, swaylock, swayidle, mpd, rmpc, satty, git XDG config. Yang selamat cuma theme-nya.
- vicinae, gtklock, scripts dulu symlink ke saatvik333/niri-dotfiles, sekarang udah jadi file sendiri di repo ini (starship dir isinya kosong, config benerannya `starship.toml`).
- `~/.config/gh/hosts.yml` (token GitHub) sengaja nggak di-track; cuma `config.yml` yang masuk.
