// Rasterize triangle edges only
void CenableWireframe::Execute() {
    glPolygonMode(GL_FRONT_AND_BACK, GL_LINE);  // <-- see mesh topology
}
