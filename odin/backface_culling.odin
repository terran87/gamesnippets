// GPU discards triangles facing away
setupBackfaceCulling :: proc() {
    enableCullFace(GL_BACK);  // <-- winding order determines front face
    glFrontFace(GL_CCW);
}
