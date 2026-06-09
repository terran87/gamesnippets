# Editor camera renders world without game HUD
func scene_view() -> void:
	Camera ed = editorCamera
	renderWorld(ed, RenderFlags::NoHUD | RenderFlags::Gizmos)  # <-- edit mode view
