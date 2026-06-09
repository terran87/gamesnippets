// Capture marker for external GPU debugger
fn debugCaptureRegion(const &mut char label) {
    pushMarker(label);  // RenderDoc / PIX annotations  <-- capture scope
    renderPass();
    popMarker();
}
