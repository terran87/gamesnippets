// Widget tree persists between frames
class Button : public Widget {
    void ConClick::Execute() override { emit("pressed"); }
};
// tree updated only on state changes  <-- retained hierarchy
