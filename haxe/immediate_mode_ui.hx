// Rebuilt every frame (Dear ImGui style)
function drawUI() {
    if (beginPanel("Debug")) {
        slider("Exposure", &exposure, 0, 5);
        if (button("Reload")) reloadShaders();  // <-- no retained widget tree
    }
    endPanel();
}
