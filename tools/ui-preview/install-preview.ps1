param(
    [switch]$Restore,
    [switch]$NoLaunch,
    [string]$GesherDir = ''
)

$ErrorActionPreference = 'Stop'
if ([string]::IsNullOrWhiteSpace($GesherDir)) {
    $GesherDir = Join-Path $env:LOCALAPPDATA 'Programs\Gesher'
}
$GesherDir = [IO.Path]::GetFullPath($GesherDir)
$bundleDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$backupDir = Join-Path $GesherDir '.android-settings-preview-original'
$marker = Join-Path $backupDir 'backup.complete'
$files = @(
    'gesher-control-panel.ps1',
    'gesher-panel-dashboard.xaml',
    'gesher-panel-confirm.xaml',
    'gesher-panel-message.xaml'
)

if (-not (Test-Path -LiteralPath $GesherDir -PathType Container)) {
    throw "Gesher installation not found at: $GesherDir. Use -GesherDir for a custom installation."
}
foreach ($name in $files) {
    if (-not (Test-Path -LiteralPath (Join-Path $GesherDir $name) -PathType Leaf)) {
        throw "Installed Gesher is missing $name. No changes were made."
    }
}

if ($Restore) {
    if (-not (Test-Path -LiteralPath $marker -PathType Leaf)) {
        throw "No completed Android Settings preview backup found at $backupDir. Nothing changed."
    }
    foreach ($name in $files) {
        if (-not (Test-Path -LiteralPath (Join-Path $backupDir $name) -PathType Leaf)) {
            throw "Backup is incomplete: $name. Nothing changed."
        }
    }
    foreach ($name in $files) {
        Copy-Item -LiteralPath (Join-Path $backupDir $name) -Destination (Join-Path $GesherDir $name) -Force
    }
    Remove-Item -LiteralPath $backupDir -Recurse -Force
    Write-Host 'Original Gesher interface restored.' -ForegroundColor Green
} else {
    foreach ($name in $files) {
        if (-not (Test-Path -LiteralPath (Join-Path $bundleDir $name) -PathType Leaf)) {
            throw "The preview ZIP must be fully extracted. Missing: $name. No changes were made."
        }
    }
    if (Test-Path -LiteralPath $backupDir) {
        if (-not (Test-Path -LiteralPath $marker -PathType Leaf)) {
            throw "An incomplete backup folder exists: $backupDir. Nothing changed."
        }
        foreach ($name in $files) {
            if (-not (Test-Path -LiteralPath (Join-Path $backupDir $name) -PathType Leaf)) {
                throw "An original backup file is missing: $name. Nothing changed."
            }
        }
    } else {
        [void](New-Item -ItemType Directory -Path $backupDir -Force)
        try {
            foreach ($name in $files) {
                Copy-Item -LiteralPath (Join-Path $GesherDir $name) -Destination (Join-Path $backupDir $name) -ErrorAction Stop
            }
            Set-Content -LiteralPath $marker -Value 'Original Gesher UI files backed up before Android Settings preview.' -Encoding Ascii
        } catch {
            Remove-Item -LiteralPath $backupDir -Recurse -Force -ErrorAction SilentlyContinue
            throw
        }
    }
    try {
        foreach ($name in $files) {
            Copy-Item -LiteralPath (Join-Path $bundleDir $name) -Destination (Join-Path $GesherDir $name) -Force
        }
    } catch {
        # A failed update should never leave a half-applied preview.
        foreach ($name in $files) {
            Copy-Item -LiteralPath (Join-Path $backupDir $name) -Destination (Join-Path $GesherDir $name) -Force -ErrorAction SilentlyContinue
        }
        throw
    }
    Write-Host 'Android Settings preview applied. The original files are backed up.' -ForegroundColor Green
}

if (-not $NoLaunch) {
    $diagnosticLauncher = Join-Path $bundleDir 'open-preview.ps1'
    if (-not (Test-Path -LiteralPath $diagnosticLauncher -PathType Leaf)) {
        throw 'Open-Preview script is missing from the extracted ZIP. The files were copied, but the panel was not launched.'
    }
    Write-Host 'Launching the preview with visible diagnostics (not the hidden native launcher)...' -ForegroundColor Cyan
    & $diagnosticLauncher -GesherDir $GesherDir
}
