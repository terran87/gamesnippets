# Widget tree persists between frames
class Button : public Widget
func on_click() override { emit("pressed"); }) -> void:
  # tree updated only on state changes  <-- retained hierarchy
