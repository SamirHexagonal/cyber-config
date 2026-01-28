# ===============================
# Instalador Tailscale silencioso
# ===============================
$tailscaleInstaller = "$env:TEMP\TailscaleInstaller.msi"
$tailscaleUrl = "https://pkgs.tailscale.com/stable/tailscale-setup-amd64.msi"

# Descargar instalador si no existe
if (-not (Test-Path $tailscaleInstaller)) {
    Write-Output "Descargando Tailscale..."
    Invoke-WebRequest $tailscaleUrl -OutFile $tailscaleInstaller -UseBasicParsing
}

# Instalar Tailscale silenciosamente
Write-Output "Instalando Tailscale..."
Start-Process "msiexec.exe" -ArgumentList "/i $tailscaleInstaller /quiet /norestart" -Wait

# Verificar instalación
if (Get-Command tailscale -ErrorAction SilentlyContinue) {
    Write-Output "Tailscale instalado correctamente"
} else {
    Write-Output "Error: Tailscale no se pudo instalar"
}
