# Regression: actually create and show an App Info window through the same
# PowerShell function used by clicking Settings > Apps > installed app.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName PresentationFramework,PresentationCore,WindowsBase
$here = (Resolve-Path (Join-Path $PSScriptRoot '../../../tools/package')).Path
$root = Join-Path $env:TEMP ('gesher-appinfo-test-' + [Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force -Path $root | Out-Null
$window = [System.Windows.Window]::new()
$window.Title = 'App Info test parent'
$window.Width = 150
$window.Height = 150
$window.Left = -2000
$window.Top = -2000
$flowDirection = [System.Windows.FlowDirection]::LeftToRight
$script:IsBusy = $false
$script:ViewState = @{ AppItems = @(
    [pscustomobject]@{
        Package='com.example.one'; Label='Test One'
        IconImage=$null; LaunchVisibility=[System.Windows.Visibility]::Visible
        SeparateWindows=$false
    },
    [pscustomobject]@{
        Package='com.example.background'; Label='Test Background'
        IconImage=$null; LaunchVisibility=[System.Windows.Visibility]::Collapsed
        SeparateWindows=$true
    }
) }
$script:OnAppLaunch = { param($package) }
$script:OnAppProxy = { param($package) }
$script:OnAppUninstall = { param($package) }
function Set-AppSeparateWindows([string] $pkg, [bool] $value) { }
function Show-AppInfoDialog([string] $pkg, [switch] $FromList, [System.Windows.Window] $OwnerWindow) { }
function Show-ModernConfirmDialog { param([string] $Title,[string] $Message,[string] $ConfirmText,[string] $CancelText, [System.Windows.Window]$OwnerWindow) return $false }
function Refresh-Dashboard { throw 'Unexpected refresh in App Info test' }

. (Join-Path $here 'gesher-ui.ps1')
. (Join-Path $here 'gesher-panel-view.ps1')
. (Join-Path $here 'gesher-android-appinfo.ps1')

$script:Opened = $false
$script:AppInfoWindowError = $null
$script:RenderedNames = @()
$script:AutoCloseTick = [System.Windows.Threading.DispatcherTimer]::new()
$script:AutoCloseTick.Interval = [TimeSpan]::FromMilliseconds(200)
$script:AutoCloseTick.Add_Tick({
    foreach ($child in @($window.OwnedWindows)) {
        if (-not $child.IsVisible) { continue }
        $script:Opened = $true
        foreach ($name in @('AppInfoLabel','AppInfoPackage','AppInfoCacheSize',
                            'AppInfoClearCache','AppInfoSeparateWindows','AppInfoBack')) {
            if (-not $child.FindName($name)) { $script:AppInfoWindowError = "Missing $name" }
        }
        $script:RenderedNames += [string]$child.Title
        $child.Close()
    }
})
$window.Show()
try {
    foreach ($pkg in @('com.example.one','com.example.background')) {
        $script:Opened = $false
        $script:AutoCloseTick.Start()
        try { Show-AndroidAppInfoWindow $pkg }
        finally { $script:AutoCloseTick.Stop() }
        if (-not $script:Opened) { throw "App Info never opened for $pkg" }
        if ($script:AppInfoWindowError) { throw $script:AppInfoWindowError }
    }
    Write-Host 'PASS: real App Info windows opened and closed for launchable and background packages'
} finally {
    $script:AutoCloseTick.Stop()
    $window.Close()
    Remove-Item -LiteralPath $root -Force -Recurse -ErrorAction SilentlyContinue
}
