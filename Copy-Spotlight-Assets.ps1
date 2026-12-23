param(
    [Parameter(Mandatory = $true)]
    [string]$Source,

    [Parameter(Mandatory = $true)]
    [string]$Destination,

    # Lock-screen photos are at least 1080p. Promo tiles and banners in the
    # Spotlight cache are smaller than this on both axes.
    [int]$MinWidth = 1920,
    [int]$MinHeight = 1080
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing

if (-not (Test-Path -LiteralPath $Source)) {
    throw "Spotlight cache not found: $Source"
}

if (-not (Test-Path -LiteralPath $Destination)) {
    New-Item -ItemType Directory -Path $Destination | Out-Null
}

function Get-ImageDisposition {
    param([string]$Path)

    $img = $null
    try {
        $img = [System.Drawing.Image]::FromFile($Path)
        $isLandscape = $img.Width -gt $img.Height
        $isFullSize = $img.Width -ge $MinWidth -and $img.Height -ge $MinHeight
        if ($isLandscape -and $isFullSize) { return 'keep' }
        return 'drop'
    }
    catch {
        return 'skip'
    }
    finally {
        if ($img) { $img.Dispose() }
    }
}

$copied = 0
$removed = 0
$skipped = 0

Get-ChildItem -LiteralPath $Destination -File -Filter *.jpg -ErrorAction SilentlyContinue | ForEach-Object {
    $file = $_
    if ((Get-ImageDisposition $file.FullName) -eq 'drop') {
        Remove-Item -LiteralPath $file.FullName -Force
        $script:removed++
    }
}

Get-ChildItem -LiteralPath $Source -File | ForEach-Object {
    $file = $_
    switch (Get-ImageDisposition $file.FullName) {
        'keep' {
            Copy-Item -LiteralPath $file.FullName -Destination (Join-Path $Destination ($file.Name + '.jpg')) -Force
            $script:copied++
        }
        'drop' { }
        default { $script:skipped++ }
    }
}

Write-Output "Copied $copied full-size landscape image(s)."
if ($removed -gt 0) {
    Write-Output "Removed $removed previously copied promo or banner image(s)."
}
if ($skipped -gt 0) {
    Write-Output "Skipped $skipped file(s) that could not be read as images."
}
