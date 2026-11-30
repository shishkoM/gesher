# Gesher Android control center — 200-source-check design audit

> Scope: source-level comparisons with Android-style interface and accessibility conventions. These are NOT 200 visual screenshots or runtime device tests. WPF pixel sizes approximate Android dp concepts; Windows scaling and accessibility must be verified live.
> Reference: https://developer.android.com/guide/topics/ui/accessibility/apps (48×48 dp interactive target guidance); target design: Android / Material 3.
> Source branch: `feature/android-settings-ui` · audit date: 2026-11-30

**Automated source checks: 200 · matching: 200 · discrepancies: 0.** These checks verify presence of expected implementation contracts; do not establish runtime rendering, physical accessibility size, or successful interaction.

## 01 · Android shell and status bar

- 001 PASS (source) — Named control AndroidShell. Evidence: `Name="AndroidShell"`
- 002 PASS (source) — Named control AndroidContentFrame. Evidence: `Name="AndroidContentFrame"`
- 003 PASS (source) — Named control AndroidClock. Evidence: `Name="AndroidClock"`
- 004 PASS (source) — Named control AndroidWifiIcon. Evidence: `Name="AndroidWifiIcon"`
- 005 PASS (source) — Named control AndroidBatteryText. Evidence: `Name="AndroidBatteryText"`
- 006 PASS (source) — Named control AndroidBatteryIcon. Evidence: `Name="AndroidBatteryIcon"`
- 007 PASS (source) — Named control AndroidBatteryFill. Evidence: `Name="AndroidBatteryFill"`
- 008 PASS (source) — Separate status bar row. Evidence: `<RowDefinition Height="34"/>`
- 009 PASS (source) — Navigation bar row. Evidence: `<RowDefinition Height="58"/>`
- 010 PASS (source) — Host clock refresh. Evidence: `$androidClock.Text = [DateTime]::Now.ToString('HH:mm')`
- 011 PASS (source) — Real wireless adapter detection. Evidence: `NetworkInterfaceType]::Wireless80211`
- 012 PASS (source) — Only connected wireless shown. Evidence: `OperationalStatus]::Up`
- 013 PASS (source) — No battery hides text. Evidence: `$androidBatteryText.Visibility = 'Collapsed'`
- 014 PASS (source) — No battery hides icon. Evidence: `$androidBatteryIcon.Visibility = 'Collapsed'`
- 015 PASS (source) — Battery percentage clamped. Evidence: `[Math]::Min(1, [double]$power.BatteryLifePercent)`
- 016 PASS (source) — Battery fill reflects charge. Evidence: `$androidBatteryFill.Width = `
- 017 PASS (source) — Windows host power source. Evidence: `[System.Windows.Forms.SystemInformation]::PowerStatus`
- 018 PASS (source) — Battery text actually shown. Evidence: `$androidBatteryText.Visibility = 'Visible'`
- 019 PASS (source) — Battery icon actually shown. Evidence: `$androidBatteryIcon.Visibility = 'Visible'`
- 020 PASS (source) — No invented cellular icon. Evidence: `Name="AndroidWifiIcon"`

## 02 · Home and launcher

- 021 PASS (source) — Named control HomePage. Evidence: `Name="HomePage"`
- 022 PASS (source) — Named control HomeAppsList. Evidence: `Name="HomeAppsList"`
- 023 PASS (source) — Named control BtnHomeSettings. Evidence: `Name="BtnHomeSettings"`
- 024 PASS (source) — Named control BtnLaunchHomeApp. Evidence: `Name="BtnLaunchHomeApp"`
- 025 PASS (source) — Home header localized. Evidence: `Text="{DynamicResource Text_brand}"`
- 026 PASS (source) — Home welcome localized. Evidence: `Text="{DynamicResource Text_cp_android_welcome}"`
- 027 PASS (source) — Home apps heading localized. Evidence: `Text="{DynamicResource Text_cp_android_apps}"`
- 028 PASS (source) — Home settings localized. Evidence: `Text="{DynamicResource Text_cp_android_settings}"`
- 029 PASS (source) — Home gear font available. Evidence: `FontFamily="Segoe UI Symbol"`
- 030 PASS (source) — Settings button accessible label. Evidence: `AutomationProperties.Name="{DynamicResource Text_cp_android_settings}"`
- 031 PASS (source) — Home app click has package binding. Evidence: `Name="BtnLaunchHomeApp" Tag="{Binding Package}"`
- 032 PASS (source) — Home app title bound. Evidence: `Text="{Binding Label}"`
- 033 PASS (source) — Home icon bound. Evidence: `Image Source="{Binding IconImage}"`
- 034 PASS (source) — App tile accessible tooltip. Evidence: `ToolTip="{Binding Label}"`
- 035 PASS (source) — App tiles WrapPanel. Evidence: `<WrapPanel ItemWidth="96" ItemHeight="105"/>`
- 036 PASS (source) — Apps list updated from source. Evidence: `$homeAppsList.ItemsSource`
- 037 PASS (source) — Home settings click routed. Evidence: `$btnHomeSettings.Add_Click({ Show-PanelPage 'Settings' })`
- 038 PASS (source) — Home navigation routed. Evidence: `Show-PanelPage 'Home'`
- 039 PASS (source) — Home visible in page handler. Evidence: `$homePage.Visibility = if ($page -eq 'Home')`
- 040 PASS (source) — App launch control event route. Evidence: `BtnLaunchHomeApp`

## 03 · Settings dashboard

- 041 PASS (source) — Named control PanelScroll. Evidence: `Name="PanelScroll"`
- 042 PASS (source) — Named control PanelLayout. Evidence: `Name="PanelLayout"`
- 043 PASS (source) — Named control UpperCardsRow. Evidence: `Name="UpperCardsRow"`
- 044 PASS (source) — Named control UpperCardsScroll. Evidence: `Name="UpperCardsScroll"`
- 045 PASS (source) — Named control UpperCards. Evidence: `Name="UpperCards"`
- 046 PASS (source) — Named control AppsSplitter. Evidence: `Name="AppsSplitter"`
- 047 PASS (source) — Named control DeviceIndicator. Evidence: `Name="DeviceIndicator"`
- 048 PASS (source) — Named control DeviceStatusText. Evidence: `Name="DeviceStatusText"`
- 049 PASS (source) — Named control BtnToggleDevice. Evidence: `Name="BtnToggleDevice"`
- 050 PASS (source) — Named control ServicesCards. Evidence: `Name="ServicesCards"`
- 051 PASS (source) — Named control ApplicationsSection. Evidence: `Name="ApplicationsSection"`
- 052 PASS (source) — Settings title localized. Evidence: `Text="{DynamicResource Text_cp_android_settings}"`
- 053 PASS (source) — Settings subtitles wrap. Evidence: `Text="{DynamicResource Text_cp_subtitle}" FontSize="13" Foreground="#74777F" Margin="0,0,0,12" TextWrapping="Wrap"`
- 054 PASS (source) — Dashboard can scroll. Evidence: `Name="PanelScroll" Visibility="Collapsed" VerticalScrollBarVisibility="Auto"`
- 055 PASS (source) — Layout scales to viewport. Evidence: `$panelLayout.Height = [Math]::Max(740, $panelScroll.ActualHeight - 48)`
- 056 PASS (source) — Above-app cards have scroll. Evidence: `Name="UpperCardsScroll" Grid.Row="1" VerticalScrollBarVisibility="Auto"`
- 057 PASS (source) — Splitter keyboard increment. Evidence: `KeyboardIncrement="24"`
- 058 PASS (source) — Splitter tooltip accessible. Evidence: `Text_cp_apps_splitter_tip`
- 059 PASS (source) — Device toggling wired. Evidence: `$btnToggleDevice.Add_Click`
- 060 PASS (source) — Settings viewport layout method. Evidence: `function Update-PanelWindowLayout`

## 04 · Google services, Store, camera

- 061 PASS (source) — Named control MicrogBadge. Evidence: `Name="MicrogBadge"`
- 062 PASS (source) — Named control MicrogBadgeText. Evidence: `Name="MicrogBadgeText"`
- 063 PASS (source) — Named control BtnEnableMicrog. Evidence: `Name="BtnEnableMicrog"`
- 064 PASS (source) — Named control BtnGoogleLogin. Evidence: `Name="BtnGoogleLogin"`
- 065 PASS (source) — Named control BtnMicrogSettings. Evidence: `Name="BtnMicrogSettings"`
- 066 PASS (source) — Named control BtnManageAccounts. Evidence: `Name="BtnManageAccounts"`
- 067 PASS (source) — Named control BtnDisableMicrog. Evidence: `Name="BtnDisableMicrog"`
- 068 PASS (source) — Named control StoreBadge. Evidence: `Name="StoreBadge"`
- 069 PASS (source) — Named control StoreBadgeText. Evidence: `Name="StoreBadgeText"`
- 070 PASS (source) — Named control BtnInstallStore. Evidence: `Name="BtnInstallStore"`
- 071 PASS (source) — Named control BtnOpenStore. Evidence: `Name="BtnOpenStore"`
- 072 PASS (source) — Named control CameraImagePickerFallback. Evidence: `Name="CameraImagePickerFallback"`
- 073 PASS (source) — Service actions wrap. Evidence: `<WrapPanel Orientation="Horizontal">`
- 074 PASS (source) — Play service description wraps. Evidence: `Text="{DynamicResource Text_cp_microg_desc}" TextWrapping="Wrap"`
- 075 PASS (source) — Store description wraps. Evidence: `Text="{DynamicResource Text_cp_store_desc}" TextWrapping="Wrap"`
- 076 PASS (source) — Camera setting explanatory tooltip. Evidence: `Text_cp_camera_image_picker_hint`
- 077 PASS (source) — MicroG view refresh. Evidence: `function Update-MicrogView`
- 078 PASS (source) — Store view refresh. Evidence: `function Update-StoreView`
- 079 PASS (source) — Camera setting update. Evidence: `function Update-CameraView`
- 080 PASS (source) — Camera setting persistence. Evidence: `function Set-CameraImagePickerEnabled`

## 05 · Updates and progress

- 081 PASS (source) — Named control UpdateVersionText. Evidence: `Name="UpdateVersionText"`
- 082 PASS (source) — Named control UpdateStatusText. Evidence: `Name="UpdateStatusText"`
- 083 PASS (source) — Named control AutomaticUpdateChecks. Evidence: `Name="AutomaticUpdateChecks"`
- 084 PASS (source) — Named control BtnCheckUpdate. Evidence: `Name="BtnCheckUpdate"`
- 085 PASS (source) — Named control BtnInstallUpdate. Evidence: `Name="BtnInstallUpdate"`
- 086 PASS (source) — Named control BtnCancelUpdate. Evidence: `Name="BtnCancelUpdate"`
- 087 PASS (source) — Named control BtnReopenPanel. Evidence: `Name="BtnReopenPanel"`
- 088 PASS (source) — Named control BtnUpdateNotes. Evidence: `Name="BtnUpdateNotes"`
- 089 PASS (source) — Named control UpdateProgress. Evidence: `Name="UpdateProgress"`
- 090 PASS (source) — Update status multiline. Evidence: `Name="UpdateStatusText" TextWrapping="Wrap"`
- 091 PASS (source) — Update buttons WrapPanel. Evidence: `<WrapPanel Margin="0,14,0,0">`
- 092 PASS (source) — Update progress indeterminate. Evidence: `Name="UpdateProgress" Height="4" IsIndeterminate="True"`
- 093 PASS (source) — Async update workers. Evidence: `function New-PanelUpdateWorker`
- 094 PASS (source) — Async update completion. Evidence: `function Complete-PanelUpdateWorker`
- 095 PASS (source) — Download cancellation path. Evidence: `function Request-PanelUpdateCancellation`
- 096 PASS (source) — Automatic update state. Evidence: `function Set-PanelAutomaticUpdateChecks`
- 097 PASS (source) — Update view state refresh. Evidence: `function Update-PanelUpdateView`
- 098 PASS (source) — Update error detail tooltip. Evidence: `$updateStatusText.ToolTip = $state.Detail`
- 099 PASS (source) — Cancelled state disables cancel. Evidence: `$btnCancelUpdate.IsEnabled = $state.Phase -ne 'Cancelling'`
- 100 PASS (source) — Update download worker disposal. Evidence: `function Dispose-PanelUpdateWorker`

## 06 · Installed apps and filtering

- 101 PASS (source) — Named control AppsList. Evidence: `Name="AppsList"`
- 102 PASS (source) — Named control AppSearch. Evidence: `Name="AppSearch"`
- 103 PASS (source) — Named control AppSearchPlaceholder. Evidence: `Name="AppSearchPlaceholder"`
- 104 PASS (source) — Named control BtnClearAppSearch. Evidence: `Name="BtnClearAppSearch"`
- 105 PASS (source) — Named control AppSearchNoMatches. Evidence: `Name="AppSearchNoMatches"`
- 106 PASS (source) — Named control AppsViewport. Evidence: `Name="AppsViewport"`
- 107 PASS (source) — Named control BtnProxyAll. Evidence: `Name="BtnProxyAll"`
- 108 PASS (source) — Named control BtnInstallApk. Evidence: `Name="BtnInstallApk"`
- 109 PASS (source) — Named control BtnSponsor. Evidence: `Name="BtnSponsor"`
- 110 PASS (source) — Named control BtnOpenLogs. Evidence: `Name="BtnOpenLogs"`
- 111 PASS (source) — App search content host. Evidence: `Name="PART_ContentHost"`
- 112 PASS (source) — App search focus border. Evidence: `Trigger Property="IsKeyboardFocusWithin" Value="True"`
- 113 PASS (source) — App search accessible text. Evidence: `AutomationProperties.Name="{DynamicResource Text_cp_apps_search_placeholder}"`
- 114 PASS (source) — Search clear accessible text. Evidence: `AutomationProperties.Name="{DynamicResource Text_cp_apps_search_clear}"`
- 115 PASS (source) — Search clear touch target. Evidence: `Name="BtnClearAppSearch" Content="&#x2715;" MinWidth="48"`
- 116 PASS (source) — Empty search wraps. Evidence: `Text_cp_apps_search_no_matches}" TextWrapping="Wrap"`
- 117 PASS (source) — Virtualizing panel. Evidence: `<ItemsPanelTemplate><VirtualizingStackPanel/></ItemsPanelTemplate>`
- 118 PASS (source) — Pixel scroll units. Evidence: `VirtualizingPanel.ScrollUnit="Pixel"`
- 119 PASS (source) — Search filter logic. Evidence: `function Update-AppsFilter`
- 120 PASS (source) — App rows refreshed. Evidence: `function Update-AppsView`

## 07 · App list row and details

- 121 PASS (source) — Material app expander style. Evidence: `x:Key="MaterialAppExpander"`
- 122 PASS (source) — Expandable preference state. Evidence: `IsExpanded, RelativeSource={RelativeSource TemplatedParent}, Mode=TwoWay`
- 123 PASS (source) — Expandable card corner radius. Evidence: `CornerRadius="24"`
- 124 PASS (source) — App row app image. Evidence: `Image Source="{Binding IconImage}" Width="36" Height="36"`
- 125 PASS (source) — App row app label tooltip. Evidence: `ToolTip="{Binding Label}" TextTrimming="CharacterEllipsis"`
- 126 PASS (source) — App package tooltip. Evidence: `ToolTip="{Binding Package}" TextTrimming="CharacterEllipsis"`
- 127 PASS (source) — Proxy text bound. Evidence: `Text="{Binding ProxyText}"`
- 128 PASS (source) — Proxy visibility bound. Evidence: `Visibility="{Binding ProxyVisibility}"`
- 129 PASS (source) — Launch visibility bound. Evidence: `Visibility="{Binding LaunchVisibility}"`
- 130 PASS (source) — Separate windows checked value. Evidence: `IsChecked="{Binding SeparateWindows, Mode=OneWay}"`
- 131 PASS (source) — Separate windows package binding. Evidence: `Tag="{Binding Package}" Margin="0,0,0,12"`
- 132 PASS (source) — Proxy button text localized. Evidence: `Text_cp_btn_proxy}`
- 133 PASS (source) — Launch button text localized. Evidence: `Text_cp_btn_launch}`
- 134 PASS (source) — App info button text localized. Evidence: `Text_cp_btn_app_info}`
- 135 PASS (source) — Uninstall button text localized. Evidence: `Text_cp_btn_uninstall}`
- 136 PASS (source) — Delete destructive style. Evidence: `Style="{StaticResource DangerButton}"`
- 137 PASS (source) — App info function. Evidence: `function Show-AppInfoDialog`
- 138 PASS (source) — App info package validation. Evidence: `function Test-PanelPackageName`
- 139 PASS (source) — Metadata background refresh. Evidence: `function Request-PanelMetadataRefresh`
- 140 PASS (source) — App info duplicate visit state. Evidence: `$script:ShowingAppInfo = $false`

## 08 · App info and permission dialogs

- 141 PASS (source) — Named control AppInfoPage. Evidence: `Name="AppInfoPage"`
- 142 PASS (source) — Named control AppInfoHost. Evidence: `Name="AppInfoHost"`
- 143 PASS (source) — Named control BtnAppInfoBack. Evidence: `Name="BtnAppInfoBack"`
- 144 PASS (source) — Named control DialogTitle. Evidence: `Name="DialogTitle"`
- 145 PASS (source) — Named control DialogSubTitle. Evidence: `Name="DialogSubTitle"`
- 146 PASS (source) — Named control DialogMessage. Evidence: `Name="DialogMessage"`
- 147 PASS (source) — Named control DialogDetail. Evidence: `Name="DialogDetail"`
- 148 PASS (source) — Named control AppIconImage. Evidence: `Name="AppIconImage"`
- 149 PASS (source) — Named control SwitchPanel. Evidence: `Name="SwitchPanel"`
- 150 PASS (source) — Named control SwitchList. Evidence: `Name="SwitchList"`
- 151 PASS (source) — Named control SwitchError. Evidence: `Name="SwitchError"`
- 152 PASS (source) — Named control BtnRevokeAdmin. Evidence: `Name="BtnRevokeAdmin"`
- 153 PASS (source) — Named control AdminStatus. Evidence: `Name="AdminStatus"`
- 154 PASS (source) — Named control BtnCancel. Evidence: `Name="BtnCancel"`
- 155 PASS (source) — Named control BtnConfirm. Evidence: `Name="BtnConfirm"`
- 156 PASS (source) — App info host inline. Evidence: `$appInfoHost.Content = $body`
- 157 PASS (source) — App info cleanup. Evidence: `$appInfoHost.Content = $null`
- 158 PASS (source) — App info close by back. Evidence: `$btnAppInfoBack.Add_Click({ Close-PanelInlineAppInfo 'Settings' })`
- 159 PASS (source) — Permission cancel owns IsCancel. Evidence: `Name="BtnCancel" IsCancel="True"`
- 160 PASS (source) — Permission confirmation owns IsDefault. Evidence: `Name="BtnConfirm" Style="{DynamicResource PanelConfirmStyle}" IsDefault="True"`

## 09 · Recent tasks and navigation

- 161 PASS (source) — Named control RecentAppsPage. Evidence: `Name="RecentAppsPage"`
- 162 PASS (source) — Named control RecentWindowsList. Evidence: `Name="RecentWindowsList"`
- 163 PASS (source) — Named control BtnOpenRecent. Evidence: `Name="BtnOpenRecent"`
- 164 PASS (source) — Named control BtnCloseRecent. Evidence: `Name="BtnCloseRecent"`
- 165 PASS (source) — Named control RecentEmpty. Evidence: `Name="RecentEmpty"`
- 166 PASS (source) — Named control NavBack. Evidence: `Name="NavBack"`
- 167 PASS (source) — Named control NavHome. Evidence: `Name="NavHome"`
- 168 PASS (source) — Named control NavRecents. Evidence: `Name="NavRecents"`
- 169 PASS (source) — Recent list uses real windows. Evidence: `[Gesher.PanelAndroidTasks]::ListWindows`
- 170 PASS (source) — Safe recent close. Evidence: `CloseWindow`
- 171 PASS (source) — Close target 48 square. Evidence: `Width="48" Height="48" VerticalAlignment="Top" HorizontalAlignment="Right"`
- 172 PASS (source) — Recents brand localized. Evidence: `Text="{DynamicResource Text_brand}" Foreground="#74777F"`
- 173 PASS (source) — Recents title tooltip. Evidence: `ToolTip="{Binding Title}"` and `TextTrimming="CharacterEllipsis"`
- 174 PASS (source) — No windows empty text. Evidence: `Text_cp_android_recents_empty`
- 175 PASS (source) — Back navigation RTL. Evidence: `$navBack.Content = if ($isHe)`
- 176 PASS (source) — Recents prior page tracked. Evidence: `$script:PageBeforeRecents = $script:PanelPage`
- 177 PASS (source) — Recents refreshed. Evidence: `function Update-RecentAppsView`
- 178 PASS (source) — Home nav wired. Evidence: `$navHome.Add_Click`
- 179 PASS (source) — Back nav wired. Evidence: `$navBack.Add_Click`
- 180 PASS (source) — Recents nav wired. Evidence: `$navRecents.Add_Click`

## 10 · Accessibility, internationalization and validation

- 181 PASS (source) — Button min 48 height. Evidence: `<Setter Property="MinHeight" Value="48"/>`
- 182 PASS (source) — Button min 48 width. Evidence: `<Setter Property="MinWidth" Value="48"/>`
- 183 PASS (source) — Checkbox min 48 height. Evidence: `<Setter Property="MinHeight" Value="48"/>`
- 184 PASS (source) — Pixel snapping dashboard. Evidence: `SnapsToDevicePixels="True"`
- 185 PASS (source) — Layout rounding dashboard. Evidence: `UseLayoutRounding="True"`
- 186 PASS (source) — Keyboard button focus visible. Evidence: `Trigger Property="IsKeyboardFocused" Value="True"`
- 187 PASS (source) — Disabled button visual state. Evidence: `Trigger Property="IsEnabled" Value="False"`
- 188 PASS (source) — Enabled checkbox semantics. Evidence: `TargetType="CheckBox"`
- 189 PASS (source) — Confirmation button style. Evidence: `x:Key="PrimaryButton"`
- 190 PASS (source) — Warning action style. Evidence: `x:Key="DangerActionButton"`
- 191 PASS (source) — Message text scroll available. Evidence: `Name="DialogMessageScroll"`
- 192 PASS (source) — Message OK default and cancel. Evidence: `Name="BtnOk" Style="{StaticResource {x:Type Button}}" IsDefault="True" IsCancel="True"`
- 193 PASS (source) — English/Hebrew: brand. Evidence: `ui-messages.json messages.brand`
- 194 PASS (source) — English/Hebrew: cp_android_welcome. Evidence: `ui-messages.json messages.cp_android_welcome`
- 195 PASS (source) — English/Hebrew: cp_android_settings. Evidence: `ui-messages.json messages.cp_android_settings`
- 196 PASS (source) — English/Hebrew: cp_android_apps. Evidence: `ui-messages.json messages.cp_android_apps`
- 197 PASS (source) — English/Hebrew: cp_android_recents. Evidence: `ui-messages.json messages.cp_android_recents`
- 198 PASS (source) — English/Hebrew: cp_android_back. Evidence: `ui-messages.json messages.cp_android_back`
- 199 PASS (source) — UI CI parses XAML. Evidence: `XamlReader`
- 200 PASS (source) — UI CI checks PowerShell syntax. Evidence: `Language.Parser`

## Runtime visual verification still required

- Capture screen at 100%, 125%, 150%, and 200% scaling, Hebrew RTL and English LTR.
- Validate WPF resource lookup, XAML loading and PowerShell syntax through the Windows Actions workflow.
- Verify App info permissions, cancel/back lifecycle, Home/Recents navigation, scrolling, and Android app window focus in a real Windows installation.
- Compare against stock Android Settings on a pinned Android 16 build, not only design token approximations.
- Retest battery display on battery-powered and desktop hosts, including low-charge and unknown-charge cases.

## Source files inspected
- `tools/package/gesher-panel-dashboard.xaml`
- `tools/package/gesher-panel-confirm.xaml`
- `tools/package/gesher-panel-message.xaml`
- `tools/package/gesher-control-panel.ps1`
- `tools/package/gesher-panel-native.ps1`
- `tools/package/ui-messages.json`
- `.github/workflows/android-settings-ui.yml`
