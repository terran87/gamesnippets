// Capture marker for external GPU debugger
function debugCaptureRegion(const char* label) {
    pushMarker(label);  // RenderDoc / PIX annotations  <-- capture scope
    renderPass();
    popMarker();
}
