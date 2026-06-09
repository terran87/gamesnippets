// Render to float buffer, values can exceed 1.0
// CPU-side technique — pseudo-code in shader comment form
// void setupHDR() {
//     bindFramebuffer(hdrFBO);  // RGBA16F
//     clearColor(0, 0, 0, 1);
//     renderScene();  // <-- sun intensity 10.0 stored without clamp
// }