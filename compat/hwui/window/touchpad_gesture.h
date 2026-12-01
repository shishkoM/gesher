// Classify DirectManipulation's cumulative content transform for one gesture.
#pragma once

#include <cmath>

namespace gesher {

class TouchpadGesture {
 public:
  struct Update {
    float vertical = 0.0f;
    float horizontal = 0.0f;
    bool begin_pinch = false;
    float scale_factor = 1.0f;
  };

  void Reset() { *this = TouchpadGesture{}; }
  bool IsPinching() const { return pinching_; }

  Update Sample(float scale, float x, float y) {
    Update result;
    if (!std::isfinite(scale) || scale <= 0.0f) return result;
    // Once a pinch begins, its translations must not become scroll events.
    if (!pinching_ && std::fabs(scale - 1.0f) >= 0.003f) {
      pinching_ = true;
      result.begin_pinch = true;
    }
    if (pinching_) {
      const float factor = scale / last_scale_;
      if (std::isfinite(factor) && factor > 0.0f &&
          std::fabs(factor - 1.0f) >= 1e-4f) {
        last_scale_ = scale;
        result.scale_factor = factor;
      }
      return result;
    }
    if (!std::isfinite(x) || !std::isfinite(y) ||
        std::fabs(x) > 1000000.0f || std::fabs(y) > 1000000.0f) return result;
    const float dx = x - last_x_;
    const float dy = y - last_y_;
    last_x_ = x;
    last_y_ = y;
    // Ignore discontinuities (e.g. a transform reset), but retain the baseline.
    if (std::fabs(dx) > 1200.0f || std::fabs(dy) > 1200.0f) return result;
    // Content follows the fingers; Android VSCROLL is positive up and HSCROLL
    // positive right. Preserve fractional wheel notches without rounding.
    constexpr float kPixelsPerNotch = 60.0f;
    result.vertical = dy / kPixelsPerNotch;
    result.horizontal = -dx / kPixelsPerNotch;
    return result;
  }

 private:
  bool pinching_ = false;
  float last_scale_ = 1.0f;
  float last_x_ = 0.0f;
  float last_y_ = 0.0f;
};

}  // namespace gesher
