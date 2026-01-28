$steamPath = "C:\Program Files (x86)\Steam"
$steamCmdPath = "C:\steamcmd"

if (Test-Path "$steamPath\steam.exe") {
    Write-Output "Steam ya instalado"
    return
}

Write-Output "Instalando Steam..."
$installer = "$env:TEMP\steam.exe"
Invoke-WebRequest "https://cdn.cloudflare.steamstatic.com/client/installer/SteamSetup.exe" -OutFile $installer
Start-Process $installer -ArgumentList "/S" -Wait

# SteamCMD
if (!(Test-Path "$steamCmdPath\steamcmd.exe")) {
    New-Item -ItemType Directory -Force -Path $steamCmdPath | Out-Null
    Invoke-WebRequest "https://steamcdn-a.akamaihd.net/client/installer/steamcmd.zip" -OutFile "$env:TEMP\steamcmd.zip"
    Expand-Archive "$env:TEMP\steamcmd.zip" $steamCmdPath -Force
}
