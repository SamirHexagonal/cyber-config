$epicPath = "C:\Program Files (x86)\Epic Games\Launcher\Portal\Binaries\Win64\EpicGamesLauncher.exe"

if (Test-Path $epicPath) {
    Write-Output "Epic ya instalado"
    return
}

Write-Output "Instalando Epic Games Launcher..."
$installer = "$env:TEMP\epic.msi"
Invoke-WebRequest "https://launcher-public-service-prod06.ol.epicgames.com/launcher/api/installer/download/EpicGamesLauncherInstaller.msi" -OutFile $installer
Start-Process "msiexec.exe" -ArgumentList "/i $installer /qn" -Wait
