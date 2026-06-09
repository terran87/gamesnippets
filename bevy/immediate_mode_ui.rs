// Bevy render graph / UI node
// Rebuilt every frame (Dear ImGui style)
fn drawUI() {
    if (beginPanel("Debug")) {
        slider("Exposure", &exposure, 0, 5);
        if (button("Reload")) reloadShaders();  // <-- no retained widget tree
    }
    endPanel();
}
