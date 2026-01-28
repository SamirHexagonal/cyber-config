$bnPath = "C:\Program Files (x86)\Battle.net\Battle.net.exe"

if (Test-Path $bnPath) {
    Write-Output "Battle.net ya instalado"
    return
}

Write-Output "Instalando Battle.net..."
$installer = "$env:TEMP\bnet.exe"
Invoke-WebRequest "https://downloader.battle.net/download/getInstaller?os=win&installer=Battle.net-Setup.exe" -OutFile $installer
Start-Process $installer -ArgumentList "--lang=esES --installpath=`"C:\Program Files (x86)\Battle.net`"" -Wait
