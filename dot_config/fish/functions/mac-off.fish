function mac-off --description "Restore Adwaita defaults + niri gtk-4.0 css"
    gsettings reset org.gnome.desktop.interface gtk-theme
    gsettings reset org.gnome.desktop.interface icon-theme
    gsettings reset org.gnome.desktop.interface color-scheme
    dconf reset /org/gnome/shell/extensions/user-theme/name
    rm -rf ~/.config/gtk-4.0
    mkdir -p ~/.config/gtk-4.0
    # backup holds symlinks as-is (green-dark links dangle since before WhiteSur install)
    cp -a ~/tmp/gtk4-backup-20261020-2258/. ~/.config/gtk-4.0/
end
