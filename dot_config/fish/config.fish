if status is-interactive
    # No greeting
    set fish_greeting

    # Use starship prompt
    if command -v starship &>/dev/null
        starship init fish | source
    end

    # Apply terminal color sequences (Material You from wallpaper)
    if test -f ~/.local/state/quickshell/user/generated/terminal/sequences.txt
        cat ~/.local/state/quickshell/user/generated/terminal/sequences.txt
    end

    # Aliases
    alias clear "printf '\033[2J\033[3J\033[1;1H'" # fix: kitty doesn't clear scrollback properly
    alias celar "printf '\033[2J\033[3J\033[1;1H'"
    alias claer "printf '\033[2J\033[3J\033[1;1H'"
    if command -v eza &>/dev/null
        alias ls 'eza --icons=auto'
    end
    alias q 'qs -c ii'
end

alias mysql "/opt/lampp/bin/mysql"

eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv fish)"

# keep system dirs first so GNOME python apps (#/usr/bin/env python3) don't get brew python (no gi)
set --path --export PATH /usr/local/sbin /usr/local/bin /usr/sbin /usr/bin /sbin /bin $PATH

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

# user binaries
set --export PATH $HOME/.local/bin $PATH

# PHP scan dir for user extensions (pdo_mysql, pdo_sqlite)
set -gx PHP_INI_SCAN_DIR ":$HOME/.config/php/conf.d"

# Google Stitch API key

set -gx PATH $HOME/Android/Sdk/emulator $HOME/Android/Sdk/platform-tools $HOME/Android/Sdk/cmdline-tools/latest/bin $PATH
if test -f ~/.config/fish/conf.d/local.fish; source ~/.config/fish/conf.d/local.fish; end
