// Bevy render graph / UI node
// Screen-space ortho UI layer
fn drawUI() {
    setOrtho(0, screenW, screenH, 0);
    disableDepth();
    for w in &mut widgets {
        drawRect(w.bounds, w.color, w.texture);
}  // <-- HUD on top
}
