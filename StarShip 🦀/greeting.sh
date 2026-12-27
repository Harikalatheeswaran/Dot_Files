# ==========================================================================================
# Random hacker greeting for bash / zsh
# ------------------------------------------------------------------------------------------
# Shows a random ASCII banner, a status line and a random quote in every new terminal.
# Install: copy to ~/.config/greeting.sh and load it from ~/.bashrc or ~/.zshrc
# (see StarShip_Setup.md).
# ==========================================================================================

_greet_colors=(32 92 36 35)   # ANSI: green, bright green, cyan, magenta
_greet_color="${_greet_colors[@]:$((RANDOM % 4)):1}"

printf '\n\033[%sm' "$_greet_color"
case $((RANDOM % 5)) in
0) cat <<'EOF'
   _   ___ ___ ___ ___ ___    ___ ___    _   _  _ _____ ___ ___
  /_\ / __/ __| __/ __/ __|  / __| _ \  /_\ | \| |_   _| __|   \
 / _ \ (_| (__| _|\__ \__ \ | (_ |   / / _ \| .` | | | | _|| |) |
/_/ \_\___\___|___|___/___/  \___|_|_\/_/ \_\_|\_| |_| |___|___/
EOF
;;
1) cat <<'EOF'
 _  _   _   ___ _  __  _____ _  _ ___   ___ _      _   _  _ ___ _____
| || | /_\ / __| |/ / |_   _| || | __| | _ \ |    /_\ | \| | __|_   _|
| __ |/ _ \ (__| ' <    | | | __ | _|  |  _/ |__ / _ \| .` | _|  | |
|_||_/_/ \_\___|_|\_\   |_| |_||_|___| |_| |____/_/ \_\_|\_|___| |_|
EOF
;;
2) cat <<'EOF'
 _____   _____ _____ ___ __  __    ___  _  _ _    ___ _  _ ___
/ __\ \ / / __|_   _| __|  \/  |  / _ \| \| | |  |_ _| \| | __|
\__ \\ V /\__ \ | | | _|| |\/| | | (_) | .` | |__ | || .` | _|
|___/ |_| |___/ |_| |___|_|  |_|  \___/|_|\_|____|___|_|\_|___|
EOF
;;
3) cat <<'EOF'
__      ___   _  _____   _   _ ___   _  _ ___ ___
\ \    / /_\ | |/ / __| | | | | _ \ | \| | __/ _ \
 \ \/\/ / _ \| ' <| _|  | |_| |  _/ | .` | _| (_) |
  \_/\_/_/ \_\_|\_\___|  \___/|_|   |_|\_|___\___/
EOF
;;
*) cat <<'EOF'
 __      __   _                    ___          _
 \ \    / /__| |__ ___ _ __  ___  | _ ) __ _ __| |__
  \ \/\/ / -_) / _/ _ \ '  \/ -_) | _ \/ _` / _| / /
   \_/\_/\___|_\__\___/_|_|_\___| |___/\__,_\__|_\_\
EOF
;;
esac

case $((RANDOM % 8)) in
0) _greet_quote='Wake up, Neo...' ;;
1) _greet_quote='Follow the white rabbit.' ;;
2) _greet_quote='There is no spoon.' ;;
3) _greet_quote='Hack the planet!' ;;
4) _greet_quote="I'm in." ;;
5) _greet_quote='All systems nominal.' ;;
6) _greet_quote='Connection secured. Proceed.' ;;
*) _greet_quote='sudo make me a sandwich.' ;;
esac

printf '\033[90m  [+] %s@%s   [+] %s\033[0m\n' "${USER:-$(whoami)}" "$(hostname)" "$(date '+%a %d %b %Y  %H:%M')"
printf '\033[32m  > %s\033[0m\n' "$_greet_quote"
unset _greet_colors _greet_color _greet_quote
