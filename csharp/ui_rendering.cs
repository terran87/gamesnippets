// Screen-space ortho UI layer
void drawUI() {
    setOrtho(0, screenW, screenH, 0);
    disableDepth();
    foreach (var w in widgets) {
        drawRect(w.bounds, w.color, w.texture);
}  // <-- HUD on top
}
