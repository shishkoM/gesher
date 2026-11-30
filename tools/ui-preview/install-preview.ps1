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
$backupDir = Join-Path $GesherDir '.android-settings-preview-035-original'
$marker = Join-Path $backupDir 'backup.complete'
$panelFiles = @(
    'gesher-control-panel.ps1',
    'gesher-panel-dashboard.xaml',
    'gesher-panel-confirm.xaml',
    'gesher-panel-message.xaml'
)
$catalogFile = 'ui-messages.json'
# The new App Info view requires the updated New-PanelView ValidateSet.
# Previous previews omitted gesher-panel-view.ps1 and would crash on app clicks.
# Keep it in optionalFiles so older four-file backups remain compatible.
$optionalFiles = @('gesher-panel-view.ps1','gesher-android-host.ps1','gesher-android-appinfo.ps1',
                   'gesher-android-appdata.ps1','gesher-panel-appinfo.xaml','gesher-panel-native.ps1')
$createdMarker = Join-Path $backupDir 'preview-created-files.txt'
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
    # Never replace the running Control Center of 0.3.0-0.3.4 with code that
    # calls 0.3.5 storage/update handlers. A previously applied older UI preview
    # also cannot be treated as if it contained the released 0.3.5 code.
    $installedPanelText = [IO.File]::ReadAllText(
        (Join-Path $GesherDir 'gesher-control-panel.ps1'), [Text.Encoding]::UTF8)
    foreach ($required in @('function Get-PcStorageSettings',
                            'function Get-PanelUpdateRejectionKey',
                            'function Update-PcStorageView')) {
        if (-not $installedPanelText.Contains($required)) {
            throw "This Android preview requires Gesher 0.3.5. The installed panel is missing $required. No changes were made."
        }
    }
    foreach ($name in $panelFiles) {
        if (-not (Test-Path -LiteralPath (Join-Path $bundleDir $name) -PathType Leaf)) {
            throw "The preview ZIP must be fully extracted. Missing: $name. No changes were made."
        }
    }
    foreach ($name in $optionalFiles) {
        if (-not (Test-Path -LiteralPath (Join-Path $bundleDir $name) -PathType Leaf)) {
            throw "The Android preview is missing: $name. No changes were made."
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
    foreach ($name in @('gesher-panel-dashboard.xaml','gesher-panel-confirm.xaml',
                      'gesher-panel-message.xaml','gesher-panel-appinfo.xaml')) {
        $txt = [IO.File]::ReadAllText((Join-Path $bundleDir $name), [Text.Encoding]::UTF8)
        foreach ($match in [regex]::Matches($txt, '\{DynamicResource Text_([A-Za-z0-9_]+)\}')) {
            $null = $neededKeys.Add($match.Groups[1].Value)
        }
    }
    foreach ($psFile in @('gesher-control-panel.ps1','gesher-android-appinfo.ps1')) {
        $panelSource = [IO.File]::ReadAllText((Join-Path $bundleDir $psFile), [Text.Encoding]::UTF8)
        foreach ($match in [regex]::Matches($panelSource, "Get-GesherText\s+['\x22]([A-Za-z0-9_]+)")) {
            $null = $neededKeys.Add($match.Groups[1].Value)
        }
    }
    # Get-GesherText also accepts keys chosen at runtime (for example the
    # charging/discharging and Bluetooth states). Scanning literal calls misses
    # these values and previously made the Control Center fail on startup.
    # Merge every missing *catalogued* translation, never replacing installed
    # translations or unrelated preferences. This works with older releases and
    # with a preview that has already been installed once.
    foreach ($entry in $sourceCatalog.messages.PSObject.Properties) {
        [void]$neededKeys.Add($entry.Name)
    }
    $added = 0
    foreach ($key in $neededKeys) {
        $entry = $sourceCatalog.messages.PSObject.Properties[$key]
        if ($null -eq $entry -or
            [string]::IsNullOrEmpty([string]$entry.Value.en) -or
            [string]::IsNullOrEmpty([string]$entry.Value.he)) {
            throw "The preview catalog is missing localized text: $key. No changes were made."
        }
        if ($null -eq $installedCatalog.messages.PSObject.Properties[$key]) {
            $installedCatalog.messages | Add-Member -NotePropertyName $key -NotePropertyValue $entry.Value
            $added++
        }
    }
    $mergedCatalog = ConvertTo-Json -InputObject $installedCatalog -Depth 20
    Write-Host "Verified $($neededKeys.Count) UI text keys (including dynamic keys). Added $added missing translations." -ForegroundColor Cyan
}

if ($Restore) {
    if (-not (Test-Path -LiteralPath $marker -PathType Leaf)) {
        throw "No completed Android Settings preview backup found at $backupDir. Nothing changed."
    }
    foreach ($name in $panelFiles) {
        if (-not (Test-Path -LiteralPath (Join-Path $backupDir $name) -PathType Leaf)) {
            throw "Backup is incomplete: $name. Nothing changed."
        }
    }
    # Backward compatible with backups created by the original four-file preview.
    # Such installations did not modify ui-messages.json, so there is no
    # catalog backup to restore unless the updated preview supplied one.
    $restoreFiles = @($panelFiles)
    if (Test-Path -LiteralPath (Join-Path $backupDir $catalogFile) -PathType Leaf) {
        $restoreFiles += $catalogFile
    }
    foreach ($name in $restoreFiles) {
        Copy-Item -LiteralPath (Join-Path $backupDir $name) -Destination (Join-Path $GesherDir $name) -Force
    }
    $created = @()
    if (Test-Path -LiteralPath $createdMarker -PathType Leaf) {
        $created = @(Get-Content -LiteralPath $createdMarker)
    }
    foreach ($name in $optionalFiles) {
        if (Test-Path -LiteralPath (Join-Path $backupDir $name) -PathType Leaf) {
            Copy-Item -LiteralPath (Join-Path $backupDir $name) -Destination (Join-Path $GesherDir $name) -Force
        } elseif ($created -contains $name) {
            Remove-Item -LiteralPath (Join-Path $GesherDir $name) -Force -ErrorAction SilentlyContinue
        }
    }
    Remove-Item -LiteralPath $backupDir -Recurse -Force
    Write-Host 'Original Gesher 0.3.5 interface restored.' -ForegroundColor Green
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
    $createdBefore = @()
    if (Test-Path -LiteralPath $createdMarker -PathType Leaf) {
        $createdBefore = @(Get-Content -LiteralPath $createdMarker)
    }
    $createdNow = @()
    # Preserve a pre-existing optional file, but never replace a genuine backup.
    foreach ($name in $optionalFiles) {
        $installed = Join-Path $GesherDir $name
        $backedUp = Join-Path $backupDir $name
        if (Test-Path -LiteralPath $installed -PathType Leaf) {
            if ($createdBefore -notcontains $name -and -not (Test-Path -LiteralPath $backedUp -PathType Leaf)) {
                Copy-Item -LiteralPath $installed -Destination $backedUp -ErrorAction Stop
            }
        } elseif ($createdBefore -notcontains $name) {
            $createdNow += $name
        }
    }
    try {
        foreach ($name in $panelFiles) {
            Copy-Item -LiteralPath (Join-Path $bundleDir $name) -Destination (Join-Path $GesherDir $name) -Force
        }
        foreach ($name in $optionalFiles) {
            Copy-Item -LiteralPath (Join-Path $bundleDir $name) -Destination (Join-Path $GesherDir $name) -Force
        }
        $createdFinal = @($createdBefore) + @($createdNow) | Select-Object -Unique
        if (@($createdFinal).Count -gt 0) {
            Set-Content -LiteralPath $createdMarker -Value $createdFinal -Encoding Ascii
        }
        # Never overwrite the entire installed locale catalog with an unrelated version.
        # Add only the missing keys required by this preview.
        [IO.File]::WriteAllText((Join-Path $GesherDir $catalogFile), $mergedCatalog, [Text.Encoding]::UTF8)
    } catch {
        # A failed update should never leave a half-applied preview.
        foreach ($name in $files) {
            Copy-Item -LiteralPath (Join-Path $backupDir $name) -Destination (Join-Path $GesherDir $name) -Force -ErrorAction SilentlyContinue
        }
        foreach ($name in $optionalFiles) {
            $original = Join-Path $backupDir $name
            $destination = Join-Path $GesherDir $name
            if (Test-Path -LiteralPath $original -PathType Leaf) {
                Copy-Item -LiteralPath $original -Destination $destination -Force -ErrorAction SilentlyContinue
            } elseif ($createdNow -contains $name) {
                Remove-Item -LiteralPath $destination -Force -ErrorAction SilentlyContinue
            }
        }
        throw
    }
    Write-Host 'Android Settings preview for Gesher 0.3.5 applied. Original files are backed up.' -ForegroundColor Green
}

if (-not $NoLaunch) {
    $diagnosticLauncher = Join-Path $bundleDir 'open-preview.ps1'
    if (-not (Test-Path -LiteralPath $diagnosticLauncher -PathType Leaf)) {
        throw 'Open-Preview script is missing from the extracted ZIP. The files were copied, but the panel was not launched.'
    }
    Write-Host 'Launching the preview with visible diagnostics (not the hidden native launcher)...' -ForegroundColor Cyan
    & $diagnosticLauncher -GesherDir $GesherDir
}
