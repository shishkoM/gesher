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
$panelFiles = @(
    'gesher-control-panel.ps1',
    'gesher-panel-dashboard.xaml',
    'gesher-panel-confirm.xaml',
    'gesher-panel-message.xaml',
    'gesher-panel-native.ps1'
)
$catalogFile = 'ui-messages.json'
$files = @($panelFiles) + @($catalogFile)

if (-not (Test-Path -LiteralPath $GesherDir -PathType Container)) {
    throw "Gesher installation not found at: $GesherDir. Use -GesherDir for a custom installation."
}
foreach ($name in $files) {
    if (-not (Test-Path -LiteralPath (Join-Path $GesherDir $name) -PathType Leaf)) {
        throw "Installed Gesher is missing $name. No changes were made."
    }
}

# The preview panel can require newer localization keys than an older installed Gesher.
# Supply *only missing keys* from the matching source catalog; keep existing translations intact.
# Validate before touching any installed files.
$mergedCatalog = $null
if (-not $Restore) {
    foreach ($name in $panelFiles) {
        if (-not (Test-Path -LiteralPath (Join-Path $bundleDir $name) -PathType Leaf)) {
            throw "The preview ZIP must be fully extracted. Missing: $name. No changes were made."
        }
    }
    $sourceCatalogPath = Join-Path $bundleDir $catalogFile
    if (-not (Test-Path -LiteralPath $sourceCatalogPath -PathType Leaf)) {
        throw "The updated ZIP must contain ui-messages.json. No changes were made."
    }
    $sourceCatalog = [IO.File]::ReadAllText($sourceCatalogPath, [Text.Encoding]::UTF8) | ConvertFrom-Json
    $installedCatalog = [IO.File]::ReadAllText((Join-Path $GesherDir $catalogFile), [Text.Encoding]::UTF8) | ConvertFrom-Json
    if ($null -eq $sourceCatalog.messages -or $null -eq $installedCatalog.messages) {
        throw "Invalid Gesher localization catalog. No changes were made."
    }
    $neededKeys = [Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
    foreach ($name in @('gesher-panel-dashboard.xaml','gesher-panel-confirm.xaml','gesher-panel-message.xaml')) {
        $txt = [IO.File]::ReadAllText((Join-Path $bundleDir $name), [Text.Encoding]::UTF8)
        foreach ($match in [regex]::Matches($txt, '\{DynamicResource Text_([A-Za-z0-9_]+)\}')) {
            $null = $neededKeys.Add($match.Groups[1].Value)
        }
    }
    $panelSource = [IO.File]::ReadAllText((Join-Path $bundleDir 'gesher-control-panel.ps1'), [Text.Encoding]::UTF8)
    foreach ($match in [regex]::Matches($panelSource, "Get-GesherText\s+['\x22]([A-Za-z0-9_]+)")) {
        $null = $neededKeys.Add($match.Groups[1].Value)
    }
    $added = 0
    foreach ($key in $neededKeys) {
        if ($null -eq $installedCatalog.messages.PSObject.Properties[$key]) {
            $entry = $sourceCatalog.messages.PSObject.Properties[$key]
            if ($null -eq $entry -or $null -eq $entry.Value.en -or $null -eq $entry.Value.he) {
                throw "The preview catalog is missing localized text: $key. No changes were made."
            }
            $installedCatalog.messages | Add-Member -NotePropertyName $key -NotePropertyValue $entry.Value
            $added++
        }
    }
    $mergedCatalog = ConvertTo-Json -InputObject $installedCatalog -Depth 20
    Write-Host "Verified $($neededKeys.Count) UI text keys. Added $added missing translations." -ForegroundColor Cyan
}

if ($Restore) {
    if (-not (Test-Path -LiteralPath $marker -PathType Leaf)) {
        throw "No completed Android Settings preview backup found at $backupDir. Nothing changed."
    }
    foreach ($name in $panelFiles) {
        if ($name -eq 'gesher-panel-native.ps1' -and
            -not (Test-Path -LiteralPath (Join-Path $backupDir $name) -PathType Leaf)) { continue }
        if (-not (Test-Path -LiteralPath (Join-Path $backupDir $name) -PathType Leaf)) {
            throw "Backup is incomplete: $name. Nothing changed."
        }
    }
    # Backward compatible with backups created by the original four-file preview.
    # Such installations did not modify ui-messages.json, so there is no
    # catalog backup to restore unless the updated preview supplied one.
    $restoreFiles = @($panelFiles | Where-Object {
        Test-Path -LiteralPath (Join-Path $backupDir $_) -PathType Leaf
    })
    if (Test-Path -LiteralPath (Join-Path $backupDir $catalogFile) -PathType Leaf) {
        $restoreFiles += $catalogFile
    }
    foreach ($name in $restoreFiles) {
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
        foreach ($name in $panelFiles) {
            if ($name -eq 'gesher-panel-native.ps1' -and
                -not (Test-Path -LiteralPath (Join-Path $backupDir $name) -PathType Leaf)) {
                # Earlier preview releases did not replace this helper. Capture the
                # installed original before the newer preview overwrites it.
                Copy-Item -LiteralPath (Join-Path $GesherDir $name) -Destination (Join-Path $backupDir $name) -ErrorAction Stop
                continue
            }
            if (-not (Test-Path -LiteralPath (Join-Path $backupDir $name) -PathType Leaf)) {
                throw "An original backup file is missing: $name. Nothing changed."
            }
        }
        # The original preview backed up four files but not ui-messages.json.
        # Capture the untouched original catalog before augmenting it.
        if (-not (Test-Path -LiteralPath (Join-Path $backupDir $catalogFile) -PathType Leaf)) {
            Copy-Item -LiteralPath (Join-Path $GesherDir $catalogFile) -Destination (Join-Path $backupDir $catalogFile) -ErrorAction Stop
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
        foreach ($name in $panelFiles) {
            Copy-Item -LiteralPath (Join-Path $bundleDir $name) -Destination (Join-Path $GesherDir $name) -Force
        }
        # Never overwrite the entire installed locale catalog with an unrelated version.
        # Add only the missing keys required by this preview.
        [IO.File]::WriteAllText((Join-Path $GesherDir $catalogFile), $mergedCatalog, [Text.Encoding]::UTF8)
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
