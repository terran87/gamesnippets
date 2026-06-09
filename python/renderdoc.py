# Capture marker for external GPU debugger
def debug_capture_region(const char* label):
    pushMarker(label)  # RenderDoc / PIX annotations  <-- capture scope
    renderPass()
    popMarker()
