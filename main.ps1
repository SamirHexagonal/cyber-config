$repo = "https://tu-repo"
$local = "C:\CyberCache"

New-Item -ItemType Directory -Force -Path $local | Out-Null

# Descargar config
Invoke-WebRequest "$repo/config.json" -OutFile "$local\config.json"
$config = Get-Content "$local\config.json" | ConvertFrom-Json

# Descargar instaladores
$paths = @(
    "install/launchers",
    "install/games",
    "install/others",
    "install/stream"
)

foreach ($path in $paths) {
    $full = "$repo/$path"
    $dest = "$local\$path"
    New-Item -ItemType Directory -Force -Path $dest | Out-Null
}

# Ejecutar launchers
foreach ($l in $config.launchers.PSObject.Properties) {
    if ($l.Value) {
        & "$local\install\launchers\$($l.Name).ps1"
    }
}

# Ejecutar juegos
foreach ($g in $config.games.steam) {
    & "$local\install\games\steam\$g.ps1"
}

foreach ($g in $config.games.epic) {
    & "$local\install\games\epic\$g.ps1"
}

# Stream
foreach ($s in $config.stream.PSObject.Properties) {
    if ($s.Value) {
        & "$local\install\stream\$($s.Name).ps1"
    }
}

# Others
foreach ($o in $config.others.PSObject.Properties) {
    if ($o.Value) {
        & "$local\install\others\$($o.Name).ps1"
    }
}