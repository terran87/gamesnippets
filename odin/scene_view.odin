// Editor camera renders world without game HUD
sceneView :: proc() {
    Camera ed = editorCamera;
    renderWorld(ed, RenderFlags::NoHUD | RenderFlags::Gizmos);  // <-- edit mode view
}
