// Widget tree persists between frames
class Button : public Widget {
    onClick :: proc() override { emit("pressed"); }
};
// tree updated only on state changes  <-- retained hierarchy
