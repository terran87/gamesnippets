// Capture marker for external GPU debugger
debugCaptureRegion :: proc(const char* label) {
    pushMarker(label);  // RenderDoc / PIX annotations  <-- capture scope
    renderPass();
    popMarker();
}
