function packettracer --wraps='env QT_QPA_PLATFORM=xcb /usr/lib/packettracer/packettracer.AppImage --appimage-extract-and-run' --description 'alias packettracer=env QT_QPA_PLATFORM=xcb /usr/lib/packettracer/packettracer.AppImage --appimage-extract-and-run'
    env QT_QPA_PLATFORM=xcb /usr/lib/packettracer/packettracer.AppImage --appimage-extract-and-run $argv
end
