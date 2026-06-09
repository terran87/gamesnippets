// Rebuilt every frame (Dear ImGui style)
// CPU-side technique — pseudo-code in shader comment form
// void drawUI() {
//     if (beginPanel("Debug")) {
//         slider("Exposure", &exposure, 0, 5);
//         if (button("Reload")) reloadShaders();  // <-- no retained widget tree
//     }
//     endPanel();
// }