# Copyright (C) 2026 The Gesher Authors; SPDX-License-Identifier: Apache-2.0
# Android launcher / Settings navigation. Existing runtime actions are reused.
$script:AndroidPage = 'home'
$homePage = $window.FindName('AndroidHomePage')
$settingsPage = $window.FindName('AndroidSettingsPage')
$homeApps = $window.FindName('AndroidHomeApps')
$homeEmpty = $window.FindName('AndroidNoApps')
$categoryList = $window.FindName('AndroidSettingsCategories')
$detailHost = $window.FindName('AndroidSettingsDetail')
$pageTitle = $window.FindName('AndroidSettingsPageTitle')
$settingsSearch = $window.FindName('AndroidSettingsSearch')
$settingsSearchHint = $window.FindName('AndroidSettingsSearchPlaceholder')
$settingsNoMatches = $window.FindName('AndroidSettingsNoMatches')

$script:AndroidRoutes = @(
    @{ Key='device'; Id='Device'; Label='android_device'; Match='runtime device start stop מכשיר הפעלה' },
    @{ Key='apps'; Id='Apps'; Label='android_all_apps'; Match='applications apps permissions אפליקציות הרשאות' },
    @{ Key='google'; Id='Google'; Label='android_google'; Match='microg google accounts גוגל חשבונות' },
    @{ Key='store'; Id='Store'; Label='android_store'; Match='aurora store חנות' },
    @{ Key='camera'; Id='Camera'; Label='android_camera'; Match='camera images מצלמה תמונות' },
    @{ Key='updates'; Id='Updates'; Label='android_updates'; Match='updates version עדכון גרסה' },
    @{ Key='about'; Id='About'; Label='android_about'; Match='about logs מידע יומנים' }
)

function Update-AndroidHomeApps {
    if (-not $homeApps) { return }
    $launchable = @($script:ViewState.AppItems | Where-Object {
        $_.LaunchVisibility -eq [System.Windows.Visibility]::Visible
    })
    $homeApps.ItemsSource = $launchable
    $homeEmpty.Visibility = if ($launchable.Count -eq 0) { 'Visible' } else { 'Collapsed' }
}

function Update-AndroidClock {
    $now = [DateTime]::Now
    $window.FindName('AndroidHomeClock').Text = $now.ToString('HH:mm')
    $window.FindName('AndroidSystemTime').Text = $now.ToString('HH:mm')
    $culture = if ($isHe) { [Globalization.CultureInfo]::GetCultureInfo('he-IL') } else {
        [Globalization.CultureInfo]::GetCultureInfo('en-US')
    }
    $window.FindName('AndroidHomeDate').Text = $now.ToString('dddd, d MMMM', $culture)
}

function Set-AndroidCategory([string] $page) {
    $rows = $panelLayout.RowDefinitions
    $visibilityNames = @{
        AndroidDeviceCard = ($page -eq 'device')
        AndroidGoogleCard = ($page -eq 'google')
        AndroidStoreCard = ($page -eq 'store')
        AndroidCameraCard = ($page -eq 'camera')
        AndroidUpdatesCard = ($page -eq 'updates')
        AndroidFooterCard = ($page -eq 'about')
        ApplicationsSection = ($page -eq 'apps')
        ServicesCards = ($page -in @('google','store'))
        UpperCardsScroll = ($page -in @('google','store','camera','updates'))
    }
    foreach ($key in $visibilityNames.Keys) {
        $target = $window.FindName($key)
        if ($target) { $target.Visibility = if ($visibilityNames[$key]) { 'Visible' } else { 'Collapsed' } }
    }
    $appsSplitter.Visibility = 'Collapsed'
    $zero = [System.Windows.GridLength]::new(0)
    $star = [System.Windows.GridLength]::new(1,[System.Windows.GridUnitType]::Star)
    $rows[0].Height = if ($page -eq 'device') { [System.Windows.GridLength]::Auto } else { $zero }
    $rows[1].Height = if ($page -in @('google','store','camera','updates')) { $star } else { $zero }
    $rows[2].Height = $zero
    $rows[3].Height = if ($page -eq 'apps') { $star } else { $zero }
    $rows[4].Height = if ($page -eq 'about') { [System.Windows.GridLength]::Auto } else { $zero }
    $upperCardsRow.MaxHeight = [double]::PositiveInfinity
    $upperCardsScroll.MaxHeight = [double]::PositiveInfinity
    $panelScroll.ScrollToTop()
}

function Show-AndroidScreen([string] $page) {
    if ($page -notin @('home','settings','device','apps','google','store','camera','updates','about')) {
        throw "Invalid Android Settings destination: $page"
    }
    $script:AndroidPage = $page
    $homePage.Visibility = if ($page -eq 'home') { 'Visible' } else { 'Collapsed' }
    $settingsPage.Visibility = if ($page -eq 'home') { 'Collapsed' } else { 'Visible' }
    $categoryList.Visibility = if ($page -eq 'settings') { 'Visible' } else { 'Collapsed' }
    $detailHost.Visibility = if ($page -notin @('home','settings')) { 'Visible' } else { 'Collapsed' }
    if ($page -eq 'home') {
        Update-AndroidHomeApps
        Update-AndroidClock
    } elseif ($page -eq 'settings') {
        $pageTitle.Text = Get-GesherText 'android_settings'
    } else {
        $route = $script:AndroidRoutes | Where-Object { $_.Key -eq $page } | Select-Object -First 1
        $pageTitle.Text = Get-GesherText $route.Label
        Set-AndroidCategory $page
    }
}

function Update-AndroidSettingsSearch {
    $query = ([string]$settingsSearch.Text).Trim()
    $settingsSearchHint.Visibility = if ($query) { 'Collapsed' } else { 'Visible' }
    $found = 0
    foreach ($route in $script:AndroidRoutes) {
        $button = $window.FindName("SettingsNav$($route.Id)")
        $summary = (Get-GesherText $route.Label) + ' ' + $route.Match
        $show = (-not $query -or $summary.IndexOf($query,[StringComparison]::CurrentCultureIgnoreCase) -ge 0)
        $button.Visibility = if ($show) { 'Visible' } else { 'Collapsed' }
        if ($show) { $found++ }
    }
    $settingsNoMatches.Visibility = if ($found -eq 0) { 'Visible' } else { 'Collapsed' }
}

$homeApps.AddHandler([System.Windows.Controls.Button]::ClickEvent,
    [System.Windows.RoutedEventHandler]{
        param($sender,$e)
        $button = $e.OriginalSource -as [System.Windows.Controls.Button]
        if (-not $button -or -not $button.Tag) { return }
        $pkg = [string]$button.Tag
        if ($pkg -match '^[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z][A-Za-z0-9_]*)+$') {
            & $script:OnAppLaunch $pkg
            $e.Handled = $true
        }
    })
$window.FindName('AndroidHomeSettingsButton').Add_Click({ Show-AndroidScreen 'settings' })
$window.FindName('AndroidHomeAppsButton').Add_Click({ Show-AndroidScreen 'apps' })
$window.FindName('AndroidSettingsBack').Add_Click({
    if ($script:AndroidPage -eq 'settings') { Show-AndroidScreen 'home' }
    else { Show-AndroidScreen 'settings' }
})
foreach ($route in $script:AndroidRoutes) {
    $window.FindName("SettingsNav$($route.Id)").Add_Click({
        param($sender,$e)
        Show-AndroidScreen ([string]$sender.Tag)
    })
}
$settingsSearch.Add_TextChanged({ Update-AndroidSettingsSearch })
$window.Add_PreviewKeyDown({
    param($sender,$e)
    if ($e.Key -ne [System.Windows.Input.Key]::Escape -or $script:AndroidPage -eq 'home') { return }
    if ([System.Windows.Input.Keyboard]::FocusedElement -is [System.Windows.Controls.TextBox]) { return }
    if ($script:AndroidPage -eq 'settings') { Show-AndroidScreen 'home' }
    else { Show-AndroidScreen 'settings' }
    $e.Handled = $true
})
$window.FindName('AndroidHomeInstallButton').Add_Click({
    if ($script:IsBusy) { return }
    $chooser = [Microsoft.Win32.OpenFileDialog]::new()
    $chooser.Filter = 'Android Packages (*.apk;*.apks;*.xapk;*.apkm;*.apk+)|*.apk;*.apks;*.xapk;*.apkm;*.apk+'
    if ($chooser.ShowDialog($window) -ne $true) { return }
    $file = $chooser.FileName
    $filename = [IO.Path]::GetFileName($file)
    $confirmed = Show-ModernConfirmDialog -Title (Get-GesherText 'android_install_title') -Message $filename -Detail (Get-GesherText 'android_install_desc') -ConfirmText (Get-GesherText 'android_install_action') -CancelText (Get-GesherText 'android_cancel')
    if ($confirmed) { [void](Start-PanelAction 'Install' @{ Files = @($file) } (Get-GesherText 'cp_installing' @($filename))) }
})
Update-AndroidHomeApps
Update-AndroidClock
Show-AndroidScreen 'home'
