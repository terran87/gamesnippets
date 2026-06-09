// Screen-space ortho UI layer
// CPU-side — pseudo HLSL comment form
// void drawUI() {
//     setOrtho(0, screenW, screenH, 0);
//     disableDepth();
//     for (auto& w : widgets)
//         drawRect(w.bounds, w.color, w.texture);  // <-- HUD on top
// }
