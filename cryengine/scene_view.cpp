// Editor camera renders world without game HUD
void CsceneView::Execute() {
    Camera ed = editorCamera;
    renderWorld(ed, RenderFlags::NoHUD | RenderFlags::Gizmos);  // <-- edit mode view
}
