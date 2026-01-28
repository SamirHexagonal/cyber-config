Invoke-WebRequest "https://edge.elgato.com/egc/windows/wl/WaveLink_Installer.exe" -OutFile "$env:TEMP\wavelink.exe"
Start-Process "$env:TEMP\wavelink.exe" -ArgumentList "/S" -Wait
