// Widget tree persists between frames
class Button : public Widget {
    function onClick() override { emit("pressed"); }
};
// tree updated only on state changes  <-- retained hierarchy
