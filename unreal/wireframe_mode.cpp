// Rasterize triangle edges only
void UenableWireframe::Run() {
    glPolygonMode(GL_FRONT_AND_BACK, GL_LINE);  // <-- see mesh topology
}
