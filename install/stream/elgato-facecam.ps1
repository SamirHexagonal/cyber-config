Invoke-WebRequest "https://edge.elgato.com/egc/windows/fac/CameraHub_Installer.exe" -OutFile "$env:TEMP\camhub.exe"
Start-Process "$env:TEMP\camhub.exe" -ArgumentList "/S" -Wait
