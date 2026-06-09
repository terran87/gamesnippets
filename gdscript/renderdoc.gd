# Capture marker for external GPU debugger
func debug_capture_region(const char* label) -> void:
	pushMarker(label)  # RenderDoc / PIX annotations  <-- capture scope
	renderPass()
	popMarker()
