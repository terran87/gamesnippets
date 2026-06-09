// GPU discards triangles facing away
// CPU-side — pseudo WGSL comment form
// void setupBackfaceCulling() {
// enableCullFace(GL_BACK);  // <-- winding order determines front face
// glFrontFace(GL_CCW);
// }
