$ErrorActionPreference = "Stop"

$dcmtkUrl = "https://dicom.offis.de/download/dcmtk/dcmtk370/bin/dcmtk-3.7.0-win64-dynamic.zip"
$scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$toolsDir = Join-Path $scriptRoot "tools"
$zipPath = Join-Path $toolsDir "dcmtk-3.7.0-win64-dynamic.zip"
$extractDir = Join-Path $toolsDir "dcmtk"
$dcm2imgPath = Join-Path $extractDir "dcmtk-3.7.0-win64-dynamic\bin\dcm2img.exe"

New-Item -ItemType Directory -Force -Path $toolsDir | Out-Null

if (Test-Path -LiteralPath $dcm2imgPath) {
    Write-Host "DCMTK is already installed: $dcm2imgPath"
    exit 0
}

Write-Host "Downloading DCMTK for Windows..."
Invoke-WebRequest -Uri $dcmtkUrl -OutFile $zipPath

Write-Host "Extracting DCMTK..."
Expand-Archive -Path $zipPath -DestinationPath $extractDir -Force

if (-not (Test-Path -LiteralPath $dcm2imgPath)) {
    throw "DCMTK installation failed. dcm2img.exe was not found after extraction."
}

Write-Host "DCMTK installed successfully: $dcm2imgPath"
