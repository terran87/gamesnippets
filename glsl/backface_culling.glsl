// GPU discards triangles facing away
// CPU-side technique — pseudo-code in shader comment form
// void setupBackfaceCulling() {
//     enableCullFace(GL_BACK);  // <-- winding order determines front face
//     glFrontFace(GL_CCW);
// }