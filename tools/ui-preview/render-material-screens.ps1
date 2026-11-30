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

    # Run the same real WPF layouts at Android's narrow phone width and in RTL.
    # This catches mirrored navigation arrows, text clipping, and layout overflow
    # that English-only full-width screenshots do not expose.
    $width = 360; $height = 780
    $window.FlowDirection = [System.Windows.FlowDirection]::RightToLeft
    $window.Resources['PanelFlowDirection'] = [System.Windows.FlowDirection]::RightToLeft
    # The real panel mirrors Back via code-behind in Hebrew; static snapshots
    # must do the same to avoid false RTL visual regressions.
    $rtlBack = $window.FindName('AndroidNavBackGlyph')
    if ($rtlBack) {
        $rtlBack.RenderTransform = [System.Windows.Media.ScaleTransform]::new(-1, 1)
    }
    foreach ($message in $catalog.PSObject.Properties) {
        if ($message.Value.he) {
            $window.Resources['Text_' + $message.Name] = [string]$message.Value.he
        }
    }
    $window.FindName('AndroidHomeDate').Text = ([DateTime]::new(2026,11,30)).ToString('dddd, d MMMM', [Globalization.CultureInfo]::GetCultureInfo('he-IL'))
    $launcherApps.ItemsSource = @([PSCustomObject]@{ Package='__gesher_settings__'; Label=[string]$catalog.android_settings.he; IconImage=$null })
    $settings.Visibility='Collapsed'; $detail.Visibility='Collapsed'
    $homeScreen.Visibility='Visible'
    Save-WpfSnapshot '05-home-he-360'
    $homeScreen.Visibility='Collapsed'; $settings.Visibility='Visible'
    $categories.Visibility='Visible'; $detail.Visibility='Collapsed'
    $window.FindName('AndroidSettingsPageTitle').Text = [string]$catalog.android_settings.he
    Save-WpfSnapshot '06-settings-he-360'
    $categories.Visibility='Collapsed'; $detail.Visibility='Visible'
    $battery.Visibility='Visible'; $notify.Visibility='Collapsed'
    $window.FindName('AndroidSettingsPageTitle').Text = [string]$catalog.android_battery.he
    Save-WpfSnapshot '07-battery-he-360'
    $battery.Visibility='Collapsed'; $notify.Visibility='Visible'
    $window.FindName('AndroidSettingsPageTitle').Text = [string]$catalog.android_notifications.he
    Save-WpfSnapshot '08-notifications-he-360'
} finally { $window.Close() }
