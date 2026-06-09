# Editor camera renders world without game HUD
def scene_view():
    Camera ed = editorCamera
    renderWorld(ed, RenderFlags::NoHUD | RenderFlags::Gizmos)  # <-- edit mode view
