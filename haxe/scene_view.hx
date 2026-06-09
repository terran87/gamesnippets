// Editor camera renders world without game HUD
function sceneView() {
    Camera ed = editorCamera;
    renderWorld(ed, RenderFlags::NoHUD | RenderFlags::Gizmos);  // <-- edit mode view
}
