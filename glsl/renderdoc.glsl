// Capture marker for external GPU debugger
// CPU-side technique — pseudo-code in shader comment form
// void debugCaptureRegion(const char* label) {
//     pushMarker(label);  // RenderDoc / PIX annotations  <-- capture scope
//     renderPass();
//     popMarker();
// }