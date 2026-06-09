# Rebuilt every frame (Dear ImGui style)
func draw_ui() -> void:
	if (beginPanel("Debug"))
	slider("Exposure", &exposure, 0, 5)
	if (button("Reload")) reloadShaders()  # <-- no retained widget tree
endPanel()
