// Capture marker for external GPU debugger
void CdebugCaptureRegion::Execute(const char* label) {
    pushMarker(label);  // RenderDoc / PIX annotations  <-- capture scope
    renderPass();
    popMarker();
}
