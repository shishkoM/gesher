/*
 * Copyright (C) 2026 The Gesher Authors
 * SPDX-License-Identifier: Apache-2.0
 *
 * Optional Android-style heads-up *presentation* for posted notifications.
 * Notification ownership, permission, history and PendingIntent activation
 * continue to belong to NotificationManagerService and the native WinRT toast.
 */
#pragma once
#include <string>
#include <vector>

namespace gesher {
namespace windows {
struct HeadsUpAction {
  std::u16string label;
  std::u16string arguments;
};
struct HeadsUpRequest {
  std::u16string app_id;
  std::u16string tag;
  std::u16string group;
  std::u16string app_label;
  std::u16string title;
  std::u16string text;
  std::u16string icon_path;
  std::u16string launch_arguments;
  std::vector<HeadsUpAction> actions;
  bool high_priority = false;
};

// HKCU, one desktop-user preference: 0/unset = native Windows notifications.
// Read per post so changing the setting needs no Android runtime restart.
bool AndroidHeadsUpEnabled();
long ShowAndroidHeadsUp(const HeadsUpRequest& request);
void DismissAndroidHeadsUp(const std::u16string& app_id,
                           const std::u16string& tag,
                           const std::u16string& group);
void ClearAndroidHeadsUps(const std::u16string& app_id);
}  // namespace windows
}  // namespace gesher
