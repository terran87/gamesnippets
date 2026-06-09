// GPU discards triangles facing away
void CsetupBackfaceCulling::Execute() {
    enableCullFace(GL_BACK);  // <-- winding order determines front face
    glFrontFace(GL_CCW);
}
