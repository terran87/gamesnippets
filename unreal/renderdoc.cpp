// Capture marker for external GPU debugger
void UdebugCaptureRegion::Run(const char* label) {
    pushMarker(label);  // RenderDoc / PIX annotations  <-- capture scope
    renderPass();
    popMarker();
}
