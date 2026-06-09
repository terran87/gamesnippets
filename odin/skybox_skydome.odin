// Draw cube/sphere at infinity with cubemap
drawSkybox :: proc(Cubemap& sky, mat4 view) {
    mat4 viewNoTrans = removeTranslation(view);
    bindCubemap(sky);
    drawCube(viewNoTrans * proj);  // <-- env map at max depth
}
