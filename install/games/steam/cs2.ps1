$steamcmd = "C:\steamcmd\steamcmd.exe"
$installDir = "D:\Games\Steam"
$appId = 730

if (Test-Path "$installDir\steamapps\appmanifest_$appId.acf") {
    Write-Output "CS2 ya instalado"
    return
}

Write-Output "Instalando CS2..."
& $steamcmd `
    +login anonymous `
    +force_install_dir $installDir `
    +app_update $appId validate `
    +quit
