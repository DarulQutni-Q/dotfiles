function flutter --wraps=flutter --description 'flutter (forces xcb Qt platform when launching the Android emulator)'
    # Bundled emulator Qt has no "wayland" platform plugin; use Xwayland instead.
    if test "$argv[1]" = emulators; and test "$argv[2]" = --launch
        set -lx QT_QPA_PLATFORM xcb
        command flutter $argv
    else
        command flutter $argv
    end
end
