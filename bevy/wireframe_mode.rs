// Rasterize triangle edges only
fn enableWireframe() {
    glPolygonMode(GL_FRONT_AND_BACK, GL_LINE);  // <-- see mesh topology
}
