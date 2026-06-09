// Screen-space ortho UI layer
drawUI :: proc() {
    setOrtho(0, screenW, screenH, 0);
    disableDepth();
    for &w in widgets {
        drawRect(w.bounds, w.color, w.texture);
}  // <-- HUD on top
}
