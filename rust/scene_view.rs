// Editor camera renders world without game HUD
fn sceneView() {
    Camera ed = editorCamera;
    renderWorld(ed, RenderFlags::NoHUD | RenderFlags::Gizmos);  // <-- edit mode view
}
