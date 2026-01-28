$path = "$env:TEMP\discord.exe"
Invoke-WebRequest "https://discord.com/api/download?platform=win" -OutFile $path
Start-Process $path -ArgumentList "/S" -Wait