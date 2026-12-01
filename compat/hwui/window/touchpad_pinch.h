// Gesher: Windows DirectManipulation touchpad pan and pinch capture.
// Attached on the window's STA thread; touchscreen WM_POINTER* input and
// ordinary wheel messages retain their existing paths.
#pragma once

#include <windows.h>

#include <functional>
#include <memory>

#include "touchpad_gesture.h"

struct IDirectManipulationManager;
struct IDirectManipulationUpdateManager;
struct IDirectManipulationViewport;

namespace gesher {

class TouchpadPinch {
 public:
  static constexpr UINT_PTR kTimerId = 0x6790;
  enum class Phase { kBegin, kUpdate, kEnd, kScroll };
  // delta is a pinch scale factor or vertical wheel notches; horizontal is
  // horizontal wheel notches for kScroll and zero for pinch events.
  using Callback = std::function<void(Phase phase, float x, float y, float delta, float horizontal)>;

  // Attaches a DirectManipulation pan-and-zoom viewport to `hwnd` (must be called
  // on the window's STA thread after COM initialization). Returns null if
  // DirectManipulation is unavailable on this system.
  static std::unique_ptr<TouchpadPinch> Attach(HWND hwnd, Callback callback);

  ~TouchpadPinch();

  TouchpadPinch(const TouchpadPinch&) = delete;
  TouchpadPinch& operator=(const TouchpadPinch&) = delete;

  // Handles DM_POINTERHITTEST: routes PT_TOUCHPAD contacts to the viewport and
  // leaves PT_TOUCH / PT_PEN untouched. Returns true if the contact was
  // accepted by DirectManipulation.
  bool OnPointerHitTest(WPARAM wparam);

  // Pumps DirectManipulation updates (called on the window's pinch timer while
  // a manipulation is running).
  void OnTimer();

  // Updates the viewport bounds when the window client area resizes.
  void OnResize(int width, int height);

  // Stops any active pinch (for example on focus loss or teardown). With
  // emit_end it ends the gesture with kPinchEnd; without, the caller's next
  // event (a focus loss) makes the translator cancel it.
  void Cancel(bool emit_end = true);

 private:
  class Handler;
  TouchpadPinch(HWND hwnd, Callback callback);

  void Emit(Phase phase, float delta, float horizontal = 0.0f);
  void StartTimer();
  void StopTimer();
  void ResetViewportTransform();
  void QueryCursorClient(float* out_x, float* out_y) const;

  HWND hwnd_ = nullptr;
  Callback callback_;
  IDirectManipulationManager* manager_ = nullptr;
  IDirectManipulationUpdateManager* update_manager_ = nullptr;
  IDirectManipulationViewport* viewport_ = nullptr;
  Handler* handler_ = nullptr;
  DWORD handler_cookie_ = 0;
  bool activated_ = false;
  bool timer_active_ = false;
  bool running_ = false;
  int idle_timer_ticks_ = 0;
  TouchpadGesture gesture_;
  float anchor_x_ = 0.0f;
  float anchor_y_ = 0.0f;
};

}  // namespace gesher
