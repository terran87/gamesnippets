// Editor camera renders world without game HUD
// CPU-side technique — pseudo-code in shader comment form
// void sceneView() {
//     Camera ed = editorCamera;
//     renderWorld(ed, RenderFlags::NoHUD | RenderFlags::Gizmos);  // <-- edit mode view
// }