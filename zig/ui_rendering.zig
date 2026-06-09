// Screen-space ortho UI layer
fn drawUI() {
    setOrtho(0, screenW, screenH, 0);
    disableDepth();
    for (widgets) |*const| w {
        drawRect(w.bounds, w.color, w.texture);
}  // <-- HUD on top
}
