// Editor camera renders world without game HUD
void UsceneView::Run() {
    Camera ed = editorCamera;
    renderWorld(ed, RenderFlags::NoHUD | RenderFlags::Gizmos);  // <-- edit mode view
}
