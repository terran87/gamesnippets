// Rebuilt every frame (Dear ImGui style)
drawUI :: proc() {
    if (beginPanel("Debug")) {
        slider("Exposure", &exposure, 0, 5);
        if (button("Reload")) reloadShaders();  // <-- no retained widget tree
    }
    endPanel();
}
