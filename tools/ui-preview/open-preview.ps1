param(
    [string]$GesherDir = ''
)

$ErrorActionPreference = 'Stop'
if ([string]::IsNullOrWhiteSpace($GesherDir)) {
    $GesherDir = Join-Path $env:LOCALAPPDATA 'Programs\Gesher'
}
$GesherDir = [IO.Path]::GetFullPath($GesherDir)
$panelPath = Join-Path $GesherDir 'gesher-control-panel.ps1'
$logDir = Join-Path ([IO.Path]::GetTempPath()) 'Gesher-Android-Preview'
$logPath = Join-Path $logDir 'launch-diagnostics.log'

if (-not (Test-Path -LiteralPath $panelPath -PathType Leaf)) {
    Write-Host "ERROR: Could not find Gesher Control Center at $panelPath" -ForegroundColor Red
    exit 1
}
foreach ($name in @('gesher-panel-view.ps1', 'gesher-runtime-files.ps1',
                   'gesher-panel-actions.ps1', 'gesher-ui.ps1')) {
    if (-not (Test-Path -LiteralPath (Join-Path $GesherDir $name) -PathType Leaf)) {
        Write-Host "ERROR: Missing $name in this Gesher installation." -ForegroundColor Red
        Write-Host 'This preview needs a recent Gesher installation with the WPF Control Center.'
        exit 1
    }
}

[IO.Directory]::CreateDirectory($logDir) | Out-Null
$now = [DateTime]::Now.ToString('yyyy-MM-dd HH:mm:ss')
Add-Content -LiteralPath $logPath -Value ( [Environment]::NewLine + '----- Preview launched ' + $now + ' -----' + [Environment]::NewLine + 'Path: ' + $panelPath ) -Encoding UTF8
Write-Host 'Opening the Gesher Control Center directly, with error messages visible...' -ForegroundColor Cyan
Write-Host 'If there is already a Gesher Control Center window, close it and run Open-Preview.cmd again.'
Write-Host "Diagnostic log: $logPath"
Write-Host ''

try {
    # Unlike gesher-launch.exe, this directly invokes the PowerShell panel
    # in an STA PowerShell host so that startup errors are not hidden.
    $watch = [Diagnostics.Stopwatch]::StartNew()
    & $panelPath
    $watch.Stop()
    Add-Content -LiteralPath $logPath -Value ("Panel exited after {0:N1}s without a terminating error." -f $watch.Elapsed.TotalSeconds) -Encoding UTF8
    if ($watch.Elapsed.TotalSeconds -lt 3) {
        Write-Warning 'The Control Center returned immediately. It may already be running in another window.'
    }
} catch {
    $details = ($_ | Format-List * -Force | Out-String)
    Add-Content -LiteralPath $logPath -Value $details -Encoding UTF8
    Write-Host ''
    Write-Host 'Gesher Control Center failed to open. Detailed error:' -ForegroundColor Red
    Write-Host $details
    Write-Host "Please send the error and/or the diagnostic log: $logPath"
    exit 1
}
