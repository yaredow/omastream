#!/usr/bin/env bash
# Helper to detect default browser with a valid profile path for yt-dlp cookie extraction
resolve_browser_arg() {
    case "$1" in
        *chromium*)
            [ -d "$HOME/.config/chromium" ] && printf "chromium\n" && return 0
            ;;
        *chrome*)
            [ -d "$HOME/.config/google-chrome" ] && printf "chrome\n" && return 0
            ;;
        *brave*)
            if [ -d "$HOME/.config/BraveSoftware/Brave-Browser" ]; then
                printf "brave\n" && return 0
            elif [ -d "$HOME/.config/BraveSoftware/Brave-Origin" ]; then
                printf "brave:%s/.config/BraveSoftware/Brave-Origin\n" "$HOME" && return 0
            fi
            ;;
        *firefox*|*zen*)
            if [ -d "$HOME/.zen" ]; then
                printf "firefox:%s/.zen\n" "$HOME" && return 0
            elif [ -d "$HOME/.mozilla/firefox" ]; then
                printf "firefox\n" && return 0
            fi
            ;;
        *vivaldi*)
            [ -d "$HOME/.config/vivaldi" ] && printf "vivaldi\n" && return 0
            ;;
        *opera*)
            [ -d "$HOME/.config/opera" ] && printf "opera\n" && return 0
            ;;
        *edge*)
            [ -d "$HOME/.config/microsoft-edge" ] && printf "edge\n" && return 0
            ;;
    esac
    return 1
}

if command -v xdg-settings >/dev/null 2>&1; then
    DESKTOP_FILE=$(xdg-settings get default-web-browser 2>/dev/null || true)
    resolve_browser_arg "$DESKTOP_FILE" && exit 0
fi

if command -v xdg-mime >/dev/null 2>&1; then
    DESKTOP_FILE=$(xdg-mime query default x-scheme-handler/http 2>/dev/null || true)
    resolve_browser_arg "$DESKTOP_FILE" && exit 0
fi

for candidate in firefox chrome chromium brave vivaldi opera edge; do
    resolve_browser_arg "$candidate" && exit 0
done

exit 1
