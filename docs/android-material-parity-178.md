# Gesher — 178 Android Material visual parity corrections

**Baseline:** the complete `feature/android-ui-0.3.5` Control Center, with all earlier Android Home, Settings, Apps, App info, Bluetooth, storage, battery, notifications and update features intact.
**Reference:** Android Settings design guidance (https://source.android.com/docs/core/settings/settings-guidelines) and Android mobile Settings patterns (https://developer.android.com/design/ui/mobile/guides/patterns/settings).

**Verified source-level changes: 178.** A line below is one changed property on a real UI control or one new command component; this is not a claim of 178 screenshot comparisons or device tests.

## Distribution
- Shell and launcher: **22**
- Settings category list: **64**
- Settings and detail pages: **26**
- Localized text hierarchy: **24**
- Global component styles: **5**
- Action semantics: **15**
- App info: **13**
- Dialogs: **9**

## Per-element audit

| # | Surface | Control / element | Property | Old | New | Explanation |
| ---: | --- | --- | --- | --- | --- | --- |
| 1 | Shell and launcher | `AndroidShell` | `Background` | `#F8F8FF` | `#F6F5FC` | Shell and launcher: adjust AndroidShell Background to current Android settings UI conventions |
| 2 | Shell and launcher | `AndroidSystemTime` | `Foreground` | `#27364E` | `#20252E` | Shell and launcher: adjust AndroidSystemTime Foreground to current Android settings UI conventions |
| 3 | Shell and launcher | `AndroidSystemTime` | `FontSize` | `14` | `13` | Shell and launcher: adjust AndroidSystemTime FontSize to current Android settings UI conventions |
| 4 | Shell and launcher | `AndroidBatteryPercent` | `FontSize` | `12` | `13` | Shell and launcher: adjust AndroidBatteryPercent FontSize to current Android settings UI conventions |
| 5 | Shell and launcher | `AndroidHomeClock` | `FontSize` | `62` | `64` | Shell and launcher: adjust AndroidHomeClock FontSize to current Android settings UI conventions |
| 6 | Shell and launcher | `AndroidHomeDate` | `FontSize` | `15` | `14` | Shell and launcher: adjust AndroidHomeDate FontSize to current Android settings UI conventions |
| 7 | Shell and launcher | `AndroidHomeDate` | `Margin` | `3,-5,0,4` | `3,-2,0,4` | Shell and launcher: adjust AndroidHomeDate Margin to current Android settings UI conventions |
| 8 | Shell and launcher | `AndroidNoApps` | `FontSize` | `14` | `15` | Shell and launcher: adjust AndroidNoApps FontSize to current Android settings UI conventions |
| 9 | Shell and launcher | `AndroidNoApps` | `Margin` | `22,34,22,0` | `24,40,24,0` | Shell and launcher: adjust AndroidNoApps Margin to current Android settings UI conventions |
| 10 | Shell and launcher | `AndroidHomeSearch` | `FontSize` | `15` | `16` | Shell and launcher: adjust AndroidHomeSearch FontSize to current Android settings UI conventions |
| 11 | Shell and launcher | `AndroidHomeSearch` | `Padding` | `0,6` | `0,10` | Shell and launcher: adjust AndroidHomeSearch Padding to current Android settings UI conventions |
| 12 | Shell and launcher | `AndroidHomeSearchHint` | `FontSize` | `15` | `16` | Shell and launcher: adjust AndroidHomeSearchHint FontSize to current Android settings UI conventions |
| 13 | Shell and launcher | `AndroidSettingsPage` | `Background` | `#F8F8FF` | `#F6F5FC` | Shell and launcher: adjust AndroidSettingsPage Background to current Android settings UI conventions |
| 14 | Shell and launcher | `AndroidSettingsPageTitle` | `FontSize` | `27` | `28` | Shell and launcher: adjust AndroidSettingsPageTitle FontSize to current Android settings UI conventions |
| 15 | Shell and launcher | `AndroidSettingsSearch` | `FontSize` | `15` | `16` | Shell and launcher: adjust AndroidSettingsSearch FontSize to current Android settings UI conventions |
| 16 | Shell and launcher | `AndroidSettingsSearchPlaceholder` | `FontSize` | `15` | `16` | Shell and launcher: adjust AndroidSettingsSearchPlaceholder FontSize to current Android settings UI conventions |
| 17 | Shell and launcher | `AndroidSettingsNoMatches` | `FontSize` | `14` | `15` | Shell and launcher: adjust AndroidSettingsNoMatches FontSize to current Android settings UI conventions |
| 18 | Shell and launcher | `AndroidSettingsNoMatches` | `TextWrapping` | `(absent)` | `Wrap` | Shell and launcher: adjust AndroidSettingsNoMatches TextWrapping to current Android settings UI conventions |
| 19 | Shell and launcher | `AndroidRecentAppsPage` | `Background` | `#F8F8FF` | `#F6F5FC` | Shell and launcher: adjust AndroidRecentAppsPage Background to current Android settings UI conventions |
| 20 | Shell and launcher | `AndroidRecentEmpty` | `FontSize` | `14` | `15` | Shell and launcher: adjust AndroidRecentEmpty FontSize to current Android settings UI conventions |
| 21 | Shell and launcher | `AndroidRecentActivate` | `MinHeight` | `104` | `96` | Shell and launcher: adjust AndroidRecentActivate MinHeight to current Android settings UI conventions |
| 22 | Shell and launcher | `AndroidRecentClose` | `AutomationProperties.Name` | `(absent)` | `{DynamicResource Text_android_close_window}` | Shell and launcher: adjust AndroidRecentClose AutomationProperties.Name to current Android settings UI conventions |
| 23 | Settings category list | `SettingsNavDevice:title` | `FontWeight` | `SemiBold` | `Medium` | Settings category list: adjust SettingsNavDevice:title FontWeight to current Android settings UI conventions |
| 24 | Settings category list | `SettingsNavDevice:icon` | `Width` | `48` | `44` | Settings category list: adjust SettingsNavDevice:icon Width to current Android settings UI conventions |
| 25 | Settings category list | `SettingsNavDevice:chevron` | `FlowDirection` | `LeftToRight` | `{DynamicResource PanelFlowDirection}` | Settings category list: adjust SettingsNavDevice:chevron FlowDirection to current Android settings UI conventions |
| 26 | Settings category list | `SettingsNavDevice:chevron` | `FontSize` | `27` | `23` | Settings category list: adjust SettingsNavDevice:chevron FontSize to current Android settings UI conventions |
| 27 | Settings category list | `SettingsNavDevice:grid` | `Width` | `60` | `56` | Settings category list: adjust SettingsNavDevice:grid Width to current Android settings UI conventions |
| 28 | Settings category list | `SettingsNavDevice:summary` | `FontSize` | `12` | `13` | Settings category list: adjust SettingsNavDevice:summary FontSize to current Android settings UI conventions |
| 29 | Settings category list | `SettingsNavApps:title` | `FontWeight` | `SemiBold` | `Medium` | Settings category list: adjust SettingsNavApps:title FontWeight to current Android settings UI conventions |
| 30 | Settings category list | `SettingsNavApps:icon` | `Width` | `48` | `44` | Settings category list: adjust SettingsNavApps:icon Width to current Android settings UI conventions |
| 31 | Settings category list | `SettingsNavApps:chevron` | `FlowDirection` | `LeftToRight` | `{DynamicResource PanelFlowDirection}` | Settings category list: adjust SettingsNavApps:chevron FlowDirection to current Android settings UI conventions |
| 32 | Settings category list | `SettingsNavApps:chevron` | `FontSize` | `27` | `23` | Settings category list: adjust SettingsNavApps:chevron FontSize to current Android settings UI conventions |
| 33 | Settings category list | `SettingsNavApps:grid` | `Width` | `60` | `56` | Settings category list: adjust SettingsNavApps:grid Width to current Android settings UI conventions |
| 34 | Settings category list | `SettingsNavApps:summary` | `FontSize` | `12` | `13` | Settings category list: adjust SettingsNavApps:summary FontSize to current Android settings UI conventions |
| 35 | Settings category list | `SettingsNavNotifications:title` | `FontWeight` | `SemiBold` | `Medium` | Settings category list: adjust SettingsNavNotifications:title FontWeight to current Android settings UI conventions |
| 36 | Settings category list | `SettingsNavNotifications:icon` | `Width` | `48` | `44` | Settings category list: adjust SettingsNavNotifications:icon Width to current Android settings UI conventions |
| 37 | Settings category list | `SettingsNavNotifications:chevron` | `FlowDirection` | `LeftToRight` | `{DynamicResource PanelFlowDirection}` | Settings category list: adjust SettingsNavNotifications:chevron FlowDirection to current Android settings UI conventions |
| 38 | Settings category list | `SettingsNavNotifications:chevron` | `FontSize` | `27` | `23` | Settings category list: adjust SettingsNavNotifications:chevron FontSize to current Android settings UI conventions |
| 39 | Settings category list | `SettingsNavNotifications:grid` | `Width` | `60` | `56` | Settings category list: adjust SettingsNavNotifications:grid Width to current Android settings UI conventions |
| 40 | Settings category list | `SettingsNavNotifications:summary` | `FontSize` | `12` | `13` | Settings category list: adjust SettingsNavNotifications:summary FontSize to current Android settings UI conventions |
| 41 | Settings category list | `SettingsNavBattery:title` | `FontWeight` | `SemiBold` | `Medium` | Settings category list: adjust SettingsNavBattery:title FontWeight to current Android settings UI conventions |
| 42 | Settings category list | `SettingsNavBattery:icon` | `Width` | `48` | `44` | Settings category list: adjust SettingsNavBattery:icon Width to current Android settings UI conventions |
| 43 | Settings category list | `SettingsNavBattery:chevron` | `FlowDirection` | `LeftToRight` | `{DynamicResource PanelFlowDirection}` | Settings category list: adjust SettingsNavBattery:chevron FlowDirection to current Android settings UI conventions |
| 44 | Settings category list | `SettingsNavBattery:chevron` | `FontSize` | `27` | `23` | Settings category list: adjust SettingsNavBattery:chevron FontSize to current Android settings UI conventions |
| 45 | Settings category list | `SettingsNavBattery:grid` | `Width` | `60` | `56` | Settings category list: adjust SettingsNavBattery:grid Width to current Android settings UI conventions |
| 46 | Settings category list | `SettingsNavStorage:title` | `FontWeight` | `SemiBold` | `Medium` | Settings category list: adjust SettingsNavStorage:title FontWeight to current Android settings UI conventions |
| 47 | Settings category list | `SettingsNavStorage:icon` | `Width` | `48` | `44` | Settings category list: adjust SettingsNavStorage:icon Width to current Android settings UI conventions |
| 48 | Settings category list | `SettingsNavStorage:chevron` | `FlowDirection` | `LeftToRight` | `{DynamicResource PanelFlowDirection}` | Settings category list: adjust SettingsNavStorage:chevron FlowDirection to current Android settings UI conventions |
| 49 | Settings category list | `SettingsNavStorage:chevron` | `FontSize` | `27` | `23` | Settings category list: adjust SettingsNavStorage:chevron FontSize to current Android settings UI conventions |
| 50 | Settings category list | `SettingsNavStorage:grid` | `Width` | `60` | `56` | Settings category list: adjust SettingsNavStorage:grid Width to current Android settings UI conventions |
| 51 | Settings category list | `SettingsNavStorage:summary` | `FontSize` | `12` | `13` | Settings category list: adjust SettingsNavStorage:summary FontSize to current Android settings UI conventions |
| 52 | Settings category list | `SettingsNavBluetooth:title` | `FontWeight` | `SemiBold` | `Medium` | Settings category list: adjust SettingsNavBluetooth:title FontWeight to current Android settings UI conventions |
| 53 | Settings category list | `SettingsNavBluetooth:icon` | `Width` | `48` | `44` | Settings category list: adjust SettingsNavBluetooth:icon Width to current Android settings UI conventions |
| 54 | Settings category list | `SettingsNavBluetooth:chevron` | `FlowDirection` | `LeftToRight` | `{DynamicResource PanelFlowDirection}` | Settings category list: adjust SettingsNavBluetooth:chevron FlowDirection to current Android settings UI conventions |
| 55 | Settings category list | `SettingsNavBluetooth:chevron` | `FontSize` | `27` | `23` | Settings category list: adjust SettingsNavBluetooth:chevron FontSize to current Android settings UI conventions |
| 56 | Settings category list | `SettingsNavBluetooth:grid` | `Width` | `60` | `56` | Settings category list: adjust SettingsNavBluetooth:grid Width to current Android settings UI conventions |
| 57 | Settings category list | `SettingsNavGoogle:title` | `FontWeight` | `SemiBold` | `Medium` | Settings category list: adjust SettingsNavGoogle:title FontWeight to current Android settings UI conventions |
| 58 | Settings category list | `SettingsNavGoogle:icon` | `Width` | `48` | `44` | Settings category list: adjust SettingsNavGoogle:icon Width to current Android settings UI conventions |
| 59 | Settings category list | `SettingsNavGoogle:chevron` | `FlowDirection` | `LeftToRight` | `{DynamicResource PanelFlowDirection}` | Settings category list: adjust SettingsNavGoogle:chevron FlowDirection to current Android settings UI conventions |
| 60 | Settings category list | `SettingsNavGoogle:chevron` | `FontSize` | `27` | `23` | Settings category list: adjust SettingsNavGoogle:chevron FontSize to current Android settings UI conventions |
| 61 | Settings category list | `SettingsNavGoogle:grid` | `Width` | `60` | `56` | Settings category list: adjust SettingsNavGoogle:grid Width to current Android settings UI conventions |
| 62 | Settings category list | `SettingsNavGoogle:summary` | `FontSize` | `12` | `13` | Settings category list: adjust SettingsNavGoogle:summary FontSize to current Android settings UI conventions |
| 63 | Settings category list | `SettingsNavStore:title` | `FontWeight` | `SemiBold` | `Medium` | Settings category list: adjust SettingsNavStore:title FontWeight to current Android settings UI conventions |
| 64 | Settings category list | `SettingsNavStore:icon` | `Width` | `48` | `44` | Settings category list: adjust SettingsNavStore:icon Width to current Android settings UI conventions |
| 65 | Settings category list | `SettingsNavStore:chevron` | `FlowDirection` | `LeftToRight` | `{DynamicResource PanelFlowDirection}` | Settings category list: adjust SettingsNavStore:chevron FlowDirection to current Android settings UI conventions |
| 66 | Settings category list | `SettingsNavStore:chevron` | `FontSize` | `27` | `23` | Settings category list: adjust SettingsNavStore:chevron FontSize to current Android settings UI conventions |
| 67 | Settings category list | `SettingsNavStore:grid` | `Width` | `60` | `56` | Settings category list: adjust SettingsNavStore:grid Width to current Android settings UI conventions |
| 68 | Settings category list | `SettingsNavStore:summary` | `FontSize` | `12` | `13` | Settings category list: adjust SettingsNavStore:summary FontSize to current Android settings UI conventions |
| 69 | Settings category list | `SettingsNavCamera:title` | `FontWeight` | `SemiBold` | `Medium` | Settings category list: adjust SettingsNavCamera:title FontWeight to current Android settings UI conventions |
| 70 | Settings category list | `SettingsNavCamera:icon` | `Width` | `48` | `44` | Settings category list: adjust SettingsNavCamera:icon Width to current Android settings UI conventions |
| 71 | Settings category list | `SettingsNavCamera:chevron` | `FlowDirection` | `LeftToRight` | `{DynamicResource PanelFlowDirection}` | Settings category list: adjust SettingsNavCamera:chevron FlowDirection to current Android settings UI conventions |
| 72 | Settings category list | `SettingsNavCamera:chevron` | `FontSize` | `27` | `23` | Settings category list: adjust SettingsNavCamera:chevron FontSize to current Android settings UI conventions |
| 73 | Settings category list | `SettingsNavCamera:grid` | `Width` | `60` | `56` | Settings category list: adjust SettingsNavCamera:grid Width to current Android settings UI conventions |
| 74 | Settings category list | `SettingsNavCamera:summary` | `FontSize` | `12` | `13` | Settings category list: adjust SettingsNavCamera:summary FontSize to current Android settings UI conventions |
| 75 | Settings category list | `SettingsNavUpdates:title` | `FontWeight` | `SemiBold` | `Medium` | Settings category list: adjust SettingsNavUpdates:title FontWeight to current Android settings UI conventions |
| 76 | Settings category list | `SettingsNavUpdates:icon` | `Width` | `48` | `44` | Settings category list: adjust SettingsNavUpdates:icon Width to current Android settings UI conventions |
| 77 | Settings category list | `SettingsNavUpdates:chevron` | `FlowDirection` | `LeftToRight` | `{DynamicResource PanelFlowDirection}` | Settings category list: adjust SettingsNavUpdates:chevron FlowDirection to current Android settings UI conventions |
| 78 | Settings category list | `SettingsNavUpdates:chevron` | `FontSize` | `27` | `23` | Settings category list: adjust SettingsNavUpdates:chevron FontSize to current Android settings UI conventions |
| 79 | Settings category list | `SettingsNavUpdates:grid` | `Width` | `60` | `56` | Settings category list: adjust SettingsNavUpdates:grid Width to current Android settings UI conventions |
| 80 | Settings category list | `SettingsNavUpdates:summary` | `FontSize` | `12` | `13` | Settings category list: adjust SettingsNavUpdates:summary FontSize to current Android settings UI conventions |
| 81 | Settings category list | `SettingsNavAbout:title` | `FontWeight` | `SemiBold` | `Medium` | Settings category list: adjust SettingsNavAbout:title FontWeight to current Android settings UI conventions |
| 82 | Settings category list | `SettingsNavAbout:icon` | `Width` | `48` | `44` | Settings category list: adjust SettingsNavAbout:icon Width to current Android settings UI conventions |
| 83 | Settings category list | `SettingsNavAbout:chevron` | `FlowDirection` | `LeftToRight` | `{DynamicResource PanelFlowDirection}` | Settings category list: adjust SettingsNavAbout:chevron FlowDirection to current Android settings UI conventions |
| 84 | Settings category list | `SettingsNavAbout:chevron` | `FontSize` | `27` | `23` | Settings category list: adjust SettingsNavAbout:chevron FontSize to current Android settings UI conventions |
| 85 | Settings category list | `SettingsNavAbout:grid` | `Width` | `60` | `56` | Settings category list: adjust SettingsNavAbout:grid Width to current Android settings UI conventions |
| 86 | Settings category list | `SettingsNavAbout:summary` | `FontSize` | `12` | `13` | Settings category list: adjust SettingsNavAbout:summary FontSize to current Android settings UI conventions |
| 87 | Settings and detail pages | `AndroidNotifyWindows` | `FontSize` | `15` | `16` | Settings and detail pages: adjust AndroidNotifyWindows FontSize to current Android settings UI conventions |
| 88 | Settings and detail pages | `AndroidNotifyAndroid` | `FontSize` | `15` | `16` | Settings and detail pages: adjust AndroidNotifyAndroid FontSize to current Android settings UI conventions |
| 89 | Settings and detail pages | `AndroidNotifyWindows` | `MinHeight` | `48` | `56` | Settings and detail pages: adjust AndroidNotifyWindows MinHeight to current Android settings UI conventions |
| 90 | Settings and detail pages | `AndroidNotifyAndroid` | `MinHeight` | `48` | `56` | Settings and detail pages: adjust AndroidNotifyAndroid MinHeight to current Android settings UI conventions |
| 91 | Settings and detail pages | `AndroidBatteryDetailPercent` | `FontSize` | `48` | `52` | Settings and detail pages: adjust AndroidBatteryDetailPercent FontSize to current Android settings UI conventions |
| 92 | Settings and detail pages | `AndroidBatteryDetailStatus` | `FontSize` | `14` | `15` | Settings and detail pages: adjust AndroidBatteryDetailStatus FontSize to current Android settings UI conventions |
| 93 | Settings and detail pages | `AndroidShowBatteryPercentage` | `MinHeight` | `52` | `56` | Settings and detail pages: adjust AndroidShowBatteryPercentage MinHeight to current Android settings UI conventions |
| 94 | Settings and detail pages | `PcStorageEnabled` | `MinHeight` | `52` | `56` | Settings and detail pages: adjust PcStorageEnabled MinHeight to current Android settings UI conventions |
| 95 | Settings and detail pages | `AndroidBluetoothStatus` | `FontSize` | `13` | `14` | Settings and detail pages: adjust AndroidBluetoothStatus FontSize to current Android settings UI conventions |
| 96 | Settings and detail pages | `AndroidAppsCount` | `FontSize` | `12` | `13` | Settings and detail pages: adjust AndroidAppsCount FontSize to current Android settings UI conventions |
| 97 | Settings and detail pages | `AndroidDeviceCard` | `Margin` | `0,0,0,8` | `0,0,0,12` | Settings and detail pages: adjust AndroidDeviceCard Margin to current Android settings UI conventions |
| 98 | Settings and detail pages | `DeviceStatusText` | `FontSize` | `13` | `14` | Settings and detail pages: adjust DeviceStatusText FontSize to current Android settings UI conventions |
| 99 | Settings and detail pages | `MicrogBadgeText` | `FontSize` | `11` | `12` | Settings and detail pages: adjust MicrogBadgeText FontSize to current Android settings UI conventions |
| 100 | Settings and detail pages | `StoreBadgeText` | `FontSize` | `11` | `12` | Settings and detail pages: adjust StoreBadgeText FontSize to current Android settings UI conventions |
| 101 | Settings and detail pages | `UpdateVersionText` | `FontSize` | `12` | `13` | Settings and detail pages: adjust UpdateVersionText FontSize to current Android settings UI conventions |
| 102 | Settings and detail pages | `UpdateStatusText` | `FontSize` | `12` | `14` | Settings and detail pages: adjust UpdateStatusText FontSize to current Android settings UI conventions |
| 103 | Settings and detail pages | `AutomaticUpdateChecks` | `FontSize` | `12` | `14` | Settings and detail pages: adjust AutomaticUpdateChecks FontSize to current Android settings UI conventions |
| 104 | Settings and detail pages | `CameraImagePickerFallback` | `FontSize` | `12` | `14` | Settings and detail pages: adjust CameraImagePickerFallback FontSize to current Android settings UI conventions |
| 105 | Settings and detail pages | `UpdateProgress` | `Height` | `4` | `6` | Settings and detail pages: adjust UpdateProgress Height to current Android settings UI conventions |
| 106 | Settings and detail pages | `AppSearch` | `FontSize` | `13` | `15` | Settings and detail pages: adjust AppSearch FontSize to current Android settings UI conventions |
| 107 | Settings and detail pages | `AppSearchPlaceholder` | `FontSize` | `13` | `15` | Settings and detail pages: adjust AppSearchPlaceholder FontSize to current Android settings UI conventions |
| 108 | Settings and detail pages | `AppSearchNoMatches` | `FontSize` | `13` | `14` | Settings and detail pages: adjust AppSearchNoMatches FontSize to current Android settings UI conventions |
| 109 | Settings and detail pages | `BtnSponsor` | `FontSize` | `12` | `13` | Settings and detail pages: adjust BtnSponsor FontSize to current Android settings UI conventions |
| 110 | Settings and detail pages | `BtnOpenLogs` | `FontSize` | `12` | `13` | Settings and detail pages: adjust BtnOpenLogs FontSize to current Android settings UI conventions |
| 111 | Settings and detail pages | `StatusMessage` | `FontSize` | `12` | `13` | Settings and detail pages: adjust StatusMessage FontSize to current Android settings UI conventions |
| 112 | Settings and detail pages | `AndroidRecentEmpty` | `Margin` | `26` | `24` | Settings and detail pages: adjust AndroidRecentEmpty Margin to current Android settings UI conventions |
| 113 | Localized text hierarchy | `android_notifications` | `FontSize` | `25` | `24` | Localized text hierarchy: adjust android_notifications FontSize to current Android settings UI conventions |
| 114 | Localized text hierarchy | `android_notifications_explainer` | `FontSize` | `13` | `14` | Localized text hierarchy: adjust android_notifications_explainer FontSize to current Android settings UI conventions |
| 115 | Localized text hierarchy | `android_notifications_popup_style` | `FontSize` | `16` | `15` | Localized text hierarchy: adjust android_notifications_popup_style FontSize to current Android settings UI conventions |
| 116 | Localized text hierarchy | `android_notifications_note` | `FontSize` | `12` | `13` | Localized text hierarchy: adjust android_notifications_note FontSize to current Android settings UI conventions |
| 117 | Localized text hierarchy | `android_battery_settings` | `FontSize` | `13` | `14` | Localized text hierarchy: adjust android_battery_settings FontSize to current Android settings UI conventions |
| 118 | Localized text hierarchy | `android_battery_host_note` | `FontSize` | `12` | `13` | Localized text hierarchy: adjust android_battery_host_note FontSize to current Android settings UI conventions |
| 119 | Localized text hierarchy | `cp_pc_storage_title` | `FontSize` | `25` | `24` | Localized text hierarchy: adjust cp_pc_storage_title FontSize to current Android settings UI conventions |
| 120 | Localized text hierarchy | `cp_pc_storage_desc` | `FontSize` | `13` | `14` | Localized text hierarchy: adjust cp_pc_storage_desc FontSize to current Android settings UI conventions |
| 121 | Localized text hierarchy | `cp_pc_storage_drives` | `FontSize` | `16` | `15` | Localized text hierarchy: adjust cp_pc_storage_drives FontSize to current Android settings UI conventions |
| 122 | Localized text hierarchy | `cp_pc_storage_blocked_note` | `FontSize` | `12` | `13` | Localized text hierarchy: adjust cp_pc_storage_blocked_note FontSize to current Android settings UI conventions |
| 123 | Localized text hierarchy | `android_bluetooth` | `FontSize` | `21` | `24` | Localized text hierarchy: adjust android_bluetooth FontSize to current Android settings UI conventions |
| 124 | Localized text hierarchy | `android_bluetooth_note` | `FontSize` | `12` | `13` | Localized text hierarchy: adjust android_bluetooth_note FontSize to current Android settings UI conventions |
| 125 | Localized text hierarchy | `android_apps_summary` | `FontSize` | `13` | `14` | Localized text hierarchy: adjust android_apps_summary FontSize to current Android settings UI conventions |
| 126 | Localized text hierarchy | `android_apps_manage` | `FontSize` | `13` | `14` | Localized text hierarchy: adjust android_apps_manage FontSize to current Android settings UI conventions |
| 127 | Localized text hierarchy | `android_apps_more` | `FontSize` | `13` | `14` | Localized text hierarchy: adjust android_apps_more FontSize to current Android settings UI conventions |
| 128 | Localized text hierarchy | `android_install_summary` | `FontSize` | `12` | `13` | Localized text hierarchy: adjust android_install_summary FontSize to current Android settings UI conventions |
| 129 | Localized text hierarchy | `android_network_summary` | `FontSize` | `12` | `13` | Localized text hierarchy: adjust android_network_summary FontSize to current Android settings UI conventions |
| 130 | Localized text hierarchy | `cp_subtitle` | `FontSize` | `13` | `14` | Localized text hierarchy: adjust cp_subtitle FontSize to current Android settings UI conventions |
| 131 | Localized text hierarchy | `cp_microg_desc` | `FontSize` | `12` | `14` | Localized text hierarchy: adjust cp_microg_desc FontSize to current Android settings UI conventions |
| 132 | Localized text hierarchy | `cp_store_desc` | `FontSize` | `12` | `14` | Localized text hierarchy: adjust cp_store_desc FontSize to current Android settings UI conventions |
| 133 | Localized text hierarchy | `cp_camera_title` | `FontSize` | `15` | `16` | Localized text hierarchy: adjust cp_camera_title FontSize to current Android settings UI conventions |
| 134 | Localized text hierarchy | `cp_microg_title` | `FontSize` | `15` | `16` | Localized text hierarchy: adjust cp_microg_title FontSize to current Android settings UI conventions |
| 135 | Localized text hierarchy | `cp_store_title` | `FontSize` | `15` | `16` | Localized text hierarchy: adjust cp_store_title FontSize to current Android settings UI conventions |
| 136 | Localized text hierarchy | `cp_apps_title` | `FontSize` | `16` | `18` | Localized text hierarchy: adjust cp_apps_title FontSize to current Android settings UI conventions |
| 137 | Global component styles | `style:AndroidDestination` | `Padding` | `8,8` | `12,10` | Global component styles: adjust style:AndroidDestination Padding to current Android settings UI conventions |
| 138 | Global component styles | `style:AndroidActionRow` | `Padding` | `16,11` | `16,13` | Global component styles: adjust style:AndroidActionRow Padding to current Android settings UI conventions |
| 139 | Global component styles | `style:AndroidActionRow` | `MinHeight` | `54` | `56` | Global component styles: adjust style:AndroidActionRow MinHeight to current Android settings UI conventions |
| 140 | Global component styles | `style:AndroidActionRow` | `FontSize` | `15` | `16` | Global component styles: adjust style:AndroidActionRow FontSize to current Android settings UI conventions |
| 141 | Global component styles | `style:AndroidLauncherTile` | `Padding` | `7,8` | `6,8` | Global component styles: adjust style:AndroidLauncherTile Padding to current Android settings UI conventions |
| 142 | Action semantics | `AndroidCommandRow style` | `structure` | `(absent)` | `present` | Create Material tonal commands with hover, pressed, focus and disabled states but no false chevron |
| 143 | Action semantics | `BtnToggleDevice` | `Style` | `{StaticResource AndroidActionRow}` | `{StaticResource AndroidCommandRow}` | Action semantics: adjust BtnToggleDevice Style to current Android settings UI conventions |
| 144 | Action semantics | `BtnEnableMicrog` | `Style` | `{StaticResource AndroidActionRow}` | `{StaticResource AndroidCommandRow}` | Action semantics: adjust BtnEnableMicrog Style to current Android settings UI conventions |
| 145 | Action semantics | `BtnGoogleLogin` | `Style` | `{StaticResource AndroidActionRow}` | `{StaticResource AndroidCommandRow}` | Action semantics: adjust BtnGoogleLogin Style to current Android settings UI conventions |
| 146 | Action semantics | `BtnMicrogSettings` | `Style` | `{StaticResource AndroidActionRow}` | `{StaticResource AndroidCommandRow}` | Action semantics: adjust BtnMicrogSettings Style to current Android settings UI conventions |
| 147 | Action semantics | `BtnManageAccounts` | `Style` | `{StaticResource AndroidActionRow}` | `{StaticResource AndroidCommandRow}` | Action semantics: adjust BtnManageAccounts Style to current Android settings UI conventions |
| 148 | Action semantics | `BtnDisableMicrog` | `Style` | `{StaticResource AndroidActionRow}` | `{StaticResource AndroidCommandRow}` | Action semantics: adjust BtnDisableMicrog Style to current Android settings UI conventions |
| 149 | Action semantics | `BtnInstallStore` | `Style` | `{StaticResource AndroidActionRow}` | `{StaticResource AndroidCommandRow}` | Action semantics: adjust BtnInstallStore Style to current Android settings UI conventions |
| 150 | Action semantics | `BtnOpenStore` | `Style` | `{StaticResource AndroidActionRow}` | `{StaticResource AndroidCommandRow}` | Action semantics: adjust BtnOpenStore Style to current Android settings UI conventions |
| 151 | Action semantics | `BtnCheckUpdate` | `Style` | `{StaticResource AndroidActionRow}` | `{StaticResource AndroidCommandRow}` | Action semantics: adjust BtnCheckUpdate Style to current Android settings UI conventions |
| 152 | Action semantics | `BtnInstallUpdate` | `Style` | `{StaticResource AndroidActionRow}` | `{StaticResource AndroidCommandRow}` | Action semantics: adjust BtnInstallUpdate Style to current Android settings UI conventions |
| 153 | Action semantics | `BtnCancelUpdate` | `Style` | `{StaticResource AndroidActionRow}` | `{StaticResource AndroidCommandRow}` | Action semantics: adjust BtnCancelUpdate Style to current Android settings UI conventions |
| 154 | Action semantics | `BtnReopenPanel` | `Style` | `{StaticResource AndroidActionRow}` | `{StaticResource AndroidCommandRow}` | Action semantics: adjust BtnReopenPanel Style to current Android settings UI conventions |
| 155 | Action semantics | `BtnUpdateNotes` | `Style` | `{StaticResource AndroidActionRow}` | `{StaticResource AndroidCommandRow}` | Action semantics: adjust BtnUpdateNotes Style to current Android settings UI conventions |
| 156 | Action semantics | `AndroidBluetoothRefresh` | `Style` | `{StaticResource AndroidActionRow}` | `{StaticResource AndroidCommandRow}` | Action semantics: adjust AndroidBluetoothRefresh Style to current Android settings UI conventions |
| 157 | App info | `AppInfoIcon` | `Width` | `67` | `64` | App info: adjust AppInfoIcon Width to current Android settings UI conventions |
| 158 | App info | `AppInfoIcon` | `Height` | `67` | `64` | App info: adjust AppInfoIcon Height to current Android settings UI conventions |
| 159 | App info | `AppInfoLabel` | `FontSize` | `23` | `24` | App info: adjust AppInfoLabel FontSize to current Android settings UI conventions |
| 160 | App info | `AppInfoLabel` | `TextWrapping` | `(absent)` | `Wrap` | App info: adjust AppInfoLabel TextWrapping to current Android settings UI conventions |
| 161 | App info | `AppInfoPackage` | `FontSize` | `12` | `13` | App info: adjust AppInfoPackage FontSize to current Android settings UI conventions |
| 162 | App info | `AppInfoDataSize` | `FontSize` | `14` | `15` | App info: adjust AppInfoDataSize FontSize to current Android settings UI conventions |
| 163 | App info | `AppInfoCacheSize` | `FontSize` | `14` | `15` | App info: adjust AppInfoCacheSize FontSize to current Android settings UI conventions |
| 164 | App info | `AppInfoClearCache` | `MinHeight` | `(absent)` | `52` | App info: adjust AppInfoClearCache MinHeight to current Android settings UI conventions |
| 165 | App info | `AppInfoPermissions` | `MinHeight` | `(absent)` | `56` | App info: adjust AppInfoPermissions MinHeight to current Android settings UI conventions |
| 166 | App info | `android_app_data` | `FontSize` | `15` | `16` | App info: adjust android_app_data FontSize to current Android settings UI conventions |
| 167 | App info | `android_app_cache` | `FontSize` | `15` | `16` | App info: adjust android_app_cache FontSize to current Android settings UI conventions |
| 168 | App info | `android_app_storage` | `FontSize` | `13` | `14` | App info: adjust android_app_storage FontSize to current Android settings UI conventions |
| 169 | App info | `android_app_permissions` | `FontSize` | `13` | `14` | App info: adjust android_app_permissions FontSize to current Android settings UI conventions |
| 170 | Dialogs | `DialogTitle` | `FontSize` | `22` | `24` | Dialogs: adjust DialogTitle FontSize to current Android settings UI conventions |
| 171 | Dialogs | `DialogSubTitle` | `FontSize` | `12` | `13` | Dialogs: adjust DialogSubTitle FontSize to current Android settings UI conventions |
| 172 | Dialogs | `DialogMessage` | `FontSize` | `14` | `15` | Dialogs: adjust DialogMessage FontSize to current Android settings UI conventions |
| 173 | Dialogs | `DialogDetail` | `FontSize` | `12` | `13` | Dialogs: adjust DialogDetail FontSize to current Android settings UI conventions |
| 174 | Dialogs | `AdminStatus` | `FontSize` | `12` | `13` | Dialogs: adjust AdminStatus FontSize to current Android settings UI conventions |
| 175 | Dialogs | `BtnCancel` | `MinWidth` | `85` | `96` | Dialogs: adjust BtnCancel MinWidth to current Android settings UI conventions |
| 176 | Dialogs | `BtnConfirm` | `MinWidth` | `85` | `96` | Dialogs: adjust BtnConfirm MinWidth to current Android settings UI conventions |
| 177 | Dialogs | `DialogMessage` | `FontSize` | `14` | `15` | Dialogs: adjust DialogMessage FontSize to current Android settings UI conventions |
| 178 | Dialogs | `BtnOk` | `MinWidth` | `85` | `96` | Dialogs: adjust BtnOk MinWidth to current Android settings UI conventions |

## Verification

- CI validates the PowerShell and actual WPF/XAML loading, app navigation, App info hosting, preview installation and backup/restore.
- `tools/test_android_material_parity.py` verifies every one of the 178 new actual property values against `docs/android-material-parity.json`.
- Windows visual verification at 100%/125%/150%/200% zoom and real Android screenshot side-by-side is still needed; WPF DIPs cannot guarantee pixel-exact match with Android dp at arbitrary display densities.
- No touchpad scrolling implementation was changed; it remains a separate Issue.
