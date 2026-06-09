# Fullscreen pass chain after main render
func post_process(Texture sceneColor) -> void:
	Texture bloom = extractBright(sceneColor)
	bloom = blur(bloom, 5)
	sceneColor = composite(sceneColor, bloom)  # <-- bloom pass
	sceneColor = tonemap(sceneColor)
	blitToScreen(sceneColor)
