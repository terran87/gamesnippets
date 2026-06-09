// GPU discards triangles facing away
void setupBackfaceCulling() {
    enableCullFace(GL_BACK);  // <-- winding order determines front face
    glFrontFace(GL_CCW);
}
