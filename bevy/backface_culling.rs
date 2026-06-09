// GPU discards triangles facing away
fn setupBackfaceCulling() {
    enableCullFace(GL_BACK);  // <-- winding order determines front face
    glFrontFace(GL_CCW);
}
