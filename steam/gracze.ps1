$ErrorActionPreference = "Stop"
$appid = 570
$response = Invoke-RestMethod -Uri "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$appid" -UseBasicParsing -TimeoutSec 20
Write-Output "Gra: $appid, liczba graczy online: $($response.response.player_count)"
