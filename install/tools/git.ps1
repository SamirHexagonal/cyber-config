# ===============================
# Instalador Git silencioso
# ===============================
$gitInstaller = "$env:TEMP\GitInstaller.exe"
$gitUrl = "https://github.com/git-for-windows/git/releases/latest/download/Git-64-bit.exe"

# Descargar instalador si no existe
if (-not (Test-Path $gitInstaller)) {
    Write-Output "Descargando Git..."
    Invoke-WebRequest $gitUrl -OutFile $gitInstaller -UseBasicParsing
}

# Instalar Git silenciosamente
Write-Output "Instalando Git..."
Start-Process $gitInstaller -ArgumentList "/VERYSILENT /NORESTART /SP-" -Wait

# Verificar instalación
if (Get-Command git -ErrorAction SilentlyContinue) {
    Write-Output "Git instalado correctamente"
} else {
    Write-Output "Error: Git no se pudo instalar"
}
