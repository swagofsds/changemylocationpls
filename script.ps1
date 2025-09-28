# Base path for new user folders
$NewBase = "D:\User"

# Map registry key names to folder names
$Folders = @{
    "Desktop"   = "Desktop"
    "Personal"  = "Documents"
    "{374DE290-123F-4565-9164-39C4925E467B}" = "Downloads"
    "My Music"  = "Music"
    "My Pictures" = "Pictures"
    "My Video"  = "Videos"
}

# Update registry for each folder
foreach ($regKey in $Folders.Keys) {
    $NewPath = Join-Path $NewBase $Folders[$regKey]

    if (-not (Test-Path $NewPath)) {
        New-Item -ItemType Directory -Path $NewPath -Force | Out-Null
    }

    Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\User Shell Folders" `
                     -Name $regKey -Value $NewPath
}

# Restart Explorer so changes take effect
Stop-Process -Name explorer -Force
Start-Process explorer

Write-Output "✅ All user folders relocated to D:\User"
