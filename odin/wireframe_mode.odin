// Rasterize triangle edges only
enableWireframe :: proc() {
    glPolygonMode(GL_FRONT_AND_BACK, GL_LINE);  // <-- see mesh topology
}
