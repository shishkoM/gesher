# Copyright (C) 2026 The Gesher Authors; SPDX-License-Identifier: Apache-2.0
# Non-runtime visual snapshots; deterministic WPF previews at phone-like width.
param([string] $OutputDirectory = '')
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName PresentationFramework,PresentationCore,WindowsBase
if (-not $OutputDirectory) {
    $OutputDirectory = Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Path) 'material-snapshots'
}
New-Item -ItemType Directory -Force -Path $OutputDirectory | Out-Null
$root = Resolve-Path (Join-Path $PSScriptRoot '../..')
$ui = Join-Path $root 'tools/package/gesher-panel-dashboard.xaml'
$catalog = (Get-Content (Join-Path $root 'tools/package/ui-messages.json') -Raw -Encoding UTF8 | ConvertFrom-Json).messages
[xml]$xml = [IO.File]::ReadAllText($ui,[Text.Encoding]::UTF8)
$reader = [System.Xml.XmlNodeReader]::new($xml)
try { $window = [System.Windows.Markup.XamlReader]::Load($reader) }
finally { $reader.Close() }
$window.Resources['PanelFlowDirection'] = [System.Windows.FlowDirection]::LeftToRight
foreach ($msg in $catalog.PSObject.Properties) {
    if ($msg.Value.en) { $window.Resources['Text_' + $msg.Name] = [string]$msg.Value.en }
}
$width = 412; $height = 824
$homeScreen = $window.FindName('AndroidHomePage')
$settings = $window.FindName('AndroidSettingsPage')
$recent = $window.FindName('AndroidRecentAppsPage')
$categories = $window.FindName('AndroidSettingsCategories')
$detail = $window.FindName('AndroidSettingsDetail')
$legacyPanel = $window.FindName('PanelScroll')
$launcherApps = $window.FindName('AndroidHomeApps')
$battery = $window.FindName('AndroidBatteryPage')
$notify = $window.FindName('AndroidNotificationsPage')
$storage = $window.FindName('AndroidStoragePage')
$bluetooth = $window.FindName('AndroidBluetoothPage')
function Save-WpfSnapshot([string] $Name) {
    $surface = $window.Content
    $surface.Measure([System.Windows.Size]::new($width,$height))
    $surface.Arrange([System.Windows.Rect]::new(0,0,$width,$height))
    $surface.UpdateLayout()
    $bitmap = [System.Windows.Media.Imaging.RenderTargetBitmap]::new(
        $width,$height,96,96,[System.Windows.Media.PixelFormats]::Pbgra32)
    $bitmap.Render($surface)
    $encoder = [System.Windows.Media.Imaging.PngBitmapEncoder]::new()
    $encoder.Frames.Add([System.Windows.Media.Imaging.BitmapFrame]::Create($bitmap))
    $dest = Join-Path $OutputDirectory "$Name.png"
    $stream = [IO.File]::Create($dest)
    try { $encoder.Save($stream) } finally { $stream.Dispose() }
    if ((Get-Item $dest).Length -lt 1024) { throw "Snapshot appears empty: $dest" }
    Write-Host "CAPTURE $Name $((Get-Item $dest).Length) bytes"
}
try {
    $homeScreen.Visibility='Visible';$settings.Visibility='Collapsed';$recent.Visibility='Collapsed'
    $legacyPanel.Visibility='Collapsed'
    $launcherApps.ItemsSource = @([PSCustomObject]@{ Package='__gesher_settings__'; Label='Settings'; IconImage=$null })
    $window.FindName('AndroidNoApps').Visibility = 'Collapsed'
    $window.FindName('AndroidSystemTime').Text = '9:41'
    $window.FindName('AndroidHomeClock').Text = '09:41'
    $window.FindName('AndroidHomeDate').Text = 'Monday, November 30'
    Save-WpfSnapshot '01-home'
    $homeScreen.Visibility='Collapsed';$settings.Visibility='Visible';$categories.Visibility='Visible'
    $detail.Visibility='Collapsed'
    Save-WpfSnapshot '02-settings'
    $categories.Visibility='Collapsed';$detail.Visibility='Visible'
    $legacyPanel.Visibility='Collapsed'
    $battery.Visibility='Visible';$notify.Visibility='Collapsed'
    $storage.Visibility='Collapsed';$bluetooth.Visibility='Collapsed'
    $window.FindName('AndroidSettingsPageTitle').Text = 'Battery'
    Save-WpfSnapshot '03-battery'
    $battery.Visibility='Collapsed';$notify.Visibility='Visible'
    $window.FindName('AndroidSettingsPageTitle').Text = 'Notifications'
    Save-WpfSnapshot '04-notifications'
} finally { $window.Close() }
