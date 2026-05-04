param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$InputDir,

    [Parameter(Position = 1)]
    [string]$OutputDir,

    [ValidateSet("DicomWindow", "AutoMinMax")]
    [string]$WindowMode = "DicomWindow"
)

$ErrorActionPreference = "Stop"

$resolvedInput = Resolve-Path -LiteralPath $InputDir
if (-not (Test-Path -LiteralPath $resolvedInput -PathType Container)) {
    throw "Input directory does not exist: $InputDir"
}

if ([string]::IsNullOrWhiteSpace($OutputDir)) {
    $OutputDir = Join-Path $resolvedInput "jpg"
}

New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null

$scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$localDcm2img = Join-Path $scriptRoot "tools\dcmtk\dcmtk-3.7.0-win64-dynamic\bin\dcm2img.exe"
$dcm2img = if (Test-Path -LiteralPath $localDcm2img) {
    $localDcm2img
} else {
    try {
        (Get-Command dcm2img.exe -ErrorAction Stop).Source
    } catch {
        throw "DCMTK was not found. Run .\install-dcmtk-windows.ps1 first, then run this converter again."
    }
}

$files = Get-ChildItem -LiteralPath $resolvedInput -File | Where-Object {
    $_.Extension -in ".dcm", ".dicom", "" -or $_.Name -match "\.dcm$"
}

if ($files.Count -eq 0) {
    Write-Host "No DICOM files found in $resolvedInput"
    exit 0
}

$converted = 0
foreach ($file in $files) {
    $outName = [IO.Path]::GetFileNameWithoutExtension($file.Name) + ".jpg"
    $outPath = Join-Path $OutputDir $outName

    if ($WindowMode -eq "DicomWindow") {
        & $dcm2img +oj +Wi 1 $file.FullName $outPath
        if ($LASTEXITCODE -ne 0) {
            & $dcm2img +oj +Wn $file.FullName $outPath
        }
    } else {
        & $dcm2img +oj +Wn $file.FullName $outPath
    }
    if ($LASTEXITCODE -ne 0) {
        throw "Failed to convert: $($file.FullName)"
    }

    $converted++
    Write-Host "Converted $($file.Name) -> $outPath"
}

Write-Host "Conversion complete. Converted $converted file(s). Output: $OutputDir"
