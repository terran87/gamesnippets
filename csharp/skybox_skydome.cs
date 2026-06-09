// Draw cube/sphere at infinity with cubemap
void drawSkybox(ref Cubemap sky, Matrix4x4 view) {
    Matrix4x4 viewNoTrans = removeTranslation(view);
    bindCubemap(sky);
    drawCube(viewNoTrans * proj);  // <-- env map at max depth
}
