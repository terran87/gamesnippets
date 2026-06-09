// Draw cube/sphere at infinity with cubemap
void UdrawSkybox::Run(Cubemap& sky, mat4 view) {
    mat4 viewNoTrans = removeTranslation(view);
    bindCubemap(sky);
    drawCube(viewNoTrans * proj);  // <-- env map at max depth
}
