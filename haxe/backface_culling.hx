// GPU discards triangles facing away
function setupBackfaceCulling() {
    enableCullFace(GL_BACK);  // <-- winding order determines front face
    glFrontFace(GL_CCW);
}
