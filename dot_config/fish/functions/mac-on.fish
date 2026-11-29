function mac-on --description "WhiteSur mac look (GNOME session)"
    gsettings set org.gnome.desktop.interface gtk-theme 'WhiteSur-Dark'
    gsettings set org.gnome.desktop.interface icon-theme 'WhiteSur-dark'
    gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
    # ext-local schema invisible to gsettings CLI; dconf path works
    dconf write /org/gnome/shell/extensions/user-theme/name "'WhiteSur-Dark'"
    rsync -a ~/tmp/whitesur-gtk4-snapshot/ ~/.config/gtk-4.0/
end
