// Widget tree persists between frames
class Button : public Widget {
    void UonClick::Run() override { emit("pressed"); }
};
// tree updated only on state changes  <-- retained hierarchy
