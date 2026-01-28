# ===============================
# Cyber Bootstrap - main.ps1
# Repo: SamirHexagonal/cyber-config
# ===============================

$RepoBase = "https://raw.githubusercontent.com/SamirHexagonal/cyber-config/main"
$LocalBase = "C:\CyberCache"

# Logs
New-Item -ItemType Directory -Force -Path $LocalBase | Out-Null
Start-Transcript -Path "$LocalBase\install.log" -Append

Write-Output "== Cyber bootstrap iniciado =="

# Descargar config.json
$configPath = "$LocalBase\config.json"
Invoke-WebRequest "$RepoBase/config.json" -OutFile $configPath -UseBasicParsing
$config = Get-Content $configPath | ConvertFrom-Json

# Función helper para descargar scripts
function Get-Script {
    param ($RelativePath)

    $localPath = "$LocalBase\$RelativePath"
    $localDir = Split-Path $localPath

    New-Item -ItemType Directory -Force -Path $localDir | Out-Null
    Invoke-WebRequest "$RepoBase/$RelativePath" -OutFile $localPath -UseBasicParsing
    return $localPath
}

# ===============================
# Launchers
# ===============================
foreach ($launcher in $config.launchers.PSObject.Properties) {
    if ($launcher.Value) {
        $script = Get-Script "install/launchers/$($launcher.Name).ps1"
        Write-Output "Instalando launcher: $($launcher.Name)"
        & $script
    }
}

# ===============================
# Juegos Steam
# ===============================
foreach ($game in $config.games.steam) {
    $script = Get-Script "install/games/steam/$game.ps1"
    Write-Output "Instalando juego Steam: $game"
    & $script
}

# ===============================
# Juegos Epic
# ===============================
foreach ($game in $config.games.epic) {
    $script = Get-Script "install/games/epic/$game.ps1"
    Write-Output "Instalando juego Epic: $game"
    & $script
}

# ===============================
# Stream tools
# ===============================
foreach ($tool in $config.stream.PSObject.Properties) {
    if ($tool.Value) {
        $script = Get-Script "install/stream/$($tool.Name).ps1"
        Write-Output "Instalando stream tool: $($tool.Name)"
        & $script
    }
}

# ===============================
# Others
# ===============================
foreach ($tool in $config.others.PSObject.Properties) {
    if ($tool.Value) {
        $script = Get-Script "install/others/$($tool.Name).ps1"
        Write-Output "Instalando otro software: $($tool.Name)"
        & $script
    }
}

Write-Output "== Cyber bootstrap finalizado =="
Stop-Transcript