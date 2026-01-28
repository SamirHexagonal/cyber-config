$path = "$env:TEMP\streamdeck.msi"
Invoke-WebRequest "https://edge.elgato.com/egc/windows/sd/Stream_Deck_6.5.msi" -OutFile $path
Start-Process "msiexec.exe" -ArgumentList "/i $path /qn" -Wait
