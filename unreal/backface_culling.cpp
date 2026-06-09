// GPU discards triangles facing away
void UsetupBackfaceCulling::Run() {
    enableCullFace(GL_BACK);  // <-- winding order determines front face
    glFrontFace(GL_CCW);
}
