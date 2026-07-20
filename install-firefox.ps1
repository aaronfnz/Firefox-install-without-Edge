# Download and install the latest Firefox (64-bit)

$downloadUrl = "https://download.mozilla.org/?product=firefox-latest&os=win64&lang=en-US"
$installer = Join-Path $env:TEMP "FirefoxSetup.exe"

Write-Host "Downloading Firefox..." -ForegroundColor Yellow

try {
    Invoke-WebRequest -Uri $downloadUrl -OutFile $installer -UseBasicParsing

    Write-Host "Installing Firefox..." -ForegroundColor Yellow

    Start-Process -FilePath $installer -ArgumentList "/S" -Wait

    Remove-Item $installer -Force

    Write-Host "Firefox installed successfully." -ForegroundColor Green

    # Launch Firefox
    Start-Process "C:\Program Files\Mozilla Firefox\firefox.exe"
}
catch {
    Write-Host "Failed to install Firefox:" -ForegroundColor Red
    Write-Host $_.Exception.Message
}