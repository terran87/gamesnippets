// Widget tree persists between frames
// CPU-side technique — pseudo-code in shader comment form
// class Button : public Widget {
//     void onClick() override { emit("pressed"); }
// };
// tree updated only on state changes  <-- retained hierarchy