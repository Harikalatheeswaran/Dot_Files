# ==========================================================================================
# Random hacker greeting for PowerShell
# ------------------------------------------------------------------------------------------
# Shows a random ASCII banner, a status line and a random quote in every new terminal.
# Install: copy to $HOME\.config\greeting.ps1 and load it from $PROFILE (see StarShip_Setup.md).
# Kept pure ASCII so Windows PowerShell 5.1 reads it correctly in any file encoding.
# ==========================================================================================

$banners = @(
@'
   _   ___ ___ ___ ___ ___    ___ ___    _   _  _ _____ ___ ___
  /_\ / __/ __| __/ __/ __|  / __| _ \  /_\ | \| |_   _| __|   \
 / _ \ (_| (__| _|\__ \__ \ | (_ |   / / _ \| .` | | | | _|| |) |
/_/ \_\___\___|___|___/___/  \___|_|_\/_/ \_\_|\_| |_| |___|___/
'@,
@'
 _  _   _   ___ _  __  _____ _  _ ___   ___ _      _   _  _ ___ _____
| || | /_\ / __| |/ / |_   _| || | __| | _ \ |    /_\ | \| | __|_   _|
| __ |/ _ \ (__| ' <    | | | __ | _|  |  _/ |__ / _ \| .` | _|  | |
|_||_/_/ \_\___|_|\_\   |_| |_||_|___| |_| |____/_/ \_\_|\_|___| |_|
'@,
@'
 _____   _____ _____ ___ __  __    ___  _  _ _    ___ _  _ ___
/ __\ \ / / __|_   _| __|  \/  |  / _ \| \| | |  |_ _| \| | __|
\__ \\ V /\__ \ | | | _|| |\/| | | (_) | .` | |__ | || .` | _|
|___/ |_| |___/ |_| |___|_|  |_|  \___/|_|\_|____|___|_|\_|___|
'@,
@'
__      ___   _  _____   _   _ ___   _  _ ___ ___
\ \    / /_\ | |/ / __| | | | | _ \ | \| | __/ _ \
 \ \/\/ / _ \| ' <| _|  | |_| |  _/ | .` | _| (_) |
  \_/\_/_/ \_\_|\_\___|  \___/|_|   |_|\_|___\___/
'@,
@'
 __      __   _                    ___          _
 \ \    / /__| |__ ___ _ __  ___  | _ ) __ _ __| |__
  \ \/\/ / -_) / _/ _ \ '  \/ -_) | _ \/ _` / _| / /
   \_/\_/\___|_\__\___/_|_|_\___| |___/\__,_\__|_\_\
'@
)

$quotes = @(
    'Wake up, Neo...'
    'Follow the white rabbit.'
    'There is no spoon.'
    'Hack the planet!'
    "I'm in."
    'All systems nominal.'
    'Connection secured. Proceed.'
    'sudo make me a sandwich.'
)

$colors = @('Green', 'DarkGreen', 'Cyan', 'Magenta')

Write-Host ''
Write-Host ($banners | Get-Random) -ForegroundColor ($colors | Get-Random)
Write-Host ('  [+] {0}@{1}   [+] {2}' -f $env:USERNAME, $env:COMPUTERNAME, (Get-Date -Format 'ddd dd MMM yyyy  HH\:mm')) -ForegroundColor DarkGray
Write-Host ('  > ' + ($quotes | Get-Random)) -ForegroundColor Green
