$path = "$env:TEMP\obs.exe"
Invoke-WebRequest "https://cdn-fastly.obsproject.com/downloads/OBS-Studio-Installer.exe" -OutFile $path
Start-Process $path -ArgumentList "/S" -Wait