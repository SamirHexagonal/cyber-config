# ===============================
# Cyber Bootstrap - main.ps1
# ===============================

$LocalBase = "C:\CyberCache"
$RepoPath = "$LocalBase\cyber-config"

# Logs
New-Item -ItemType Directory -Force -Path $LocalBase | Out-Null
Start-Transcript -Path "$LocalBase\install.log" -Append

Write-Output "== Cyber bootstrap iniciado =="

# ===============================
# 1️⃣ Instalar Git si no existe
# ===============================
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Output "Git no encontrado, instalando..."
    $gitScript = "$LocalBase\install\tools\git.ps1"
    if (-not (Test-Path $gitScript)) {
        New-Item -ItemType Directory -Force -Path "$LocalBase\install\tools" | Out-Null
        Invoke-WebRequest "https://raw.githubusercontent.com/SamirHexagonal/cyber-config/main/install/tools/git.ps1" -OutFile $gitScript
    }
    & $gitScript
} else {
    Write-Output "Git ya instalado"
}

# ===============================
# 2️⃣ Clonar o actualizar repo
# ===============================
if (-not (Test-Path $RepoPath)) {
    Write-Output "Clonando repo..."
    git clone https://github.com/SamirHexagonal/cyber-config.git $RepoPath
} else {
    Write-Output "Repo ya clonado, actualizando..."
    cd $RepoPath
    git pull
}

# ===============================
# 3️⃣ Instalar Tailscale si no existe
# ===============================
if (-not (Get-Command tailscale -ErrorAction SilentlyContinue)) {
    Write-Output "Tailscale no encontrado, instalando..."
    $tailscaleScript = "$RepoPath/install/tools/tailscale.ps1"
    & $tailscaleScript
} else {
    Write-Output "Tailscale ya instalado"
}

# ===============================
# 4️⃣ Ejecutar el resto del bootstrap
# ===============================
$configPath = "$RepoPath/config.json"
$config = Get-Content $configPath | ConvertFrom-Json

function Run-Scripts($category, $folder) {
    foreach ($item in $category.PSObject.Properties) {
        if ($item.Value) {
            $scriptPath = "$RepoPath/install/$folder/$($item.Name).ps1"
            if (Test-Path $scriptPath) {
                Write-Output "Instalando $folder: $($item.Name)"
                & $scriptPath
            } else {
                Write-Output "No se encontró script: $scriptPath"
            }
        }
    }
}

# Launchers
Run-Scripts $config.launchers "launchers"

# Juegos Steam
foreach ($game in $config.games.steam) {
    $scriptPath = "$RepoPath/install/games/steam/$game.ps1"
    if (Test-Path $scriptPath) { & $scriptPath }
}

# Juegos Epic
foreach ($game in $config.games.epic) {
    $scriptPath = "$RepoPath/install/games/epic/$game.ps1"
    if (Test-Path $scriptPath) { & $scriptPath }
}

# Stream
Run-Scripts $config.stream "stream"

# Others
Run-Scripts $config.others "others"

Write-Output "== Cyber bootstrap finalizado =="
Stop-Transcript
