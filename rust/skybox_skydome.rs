// Draw cube/sphere at infinity with cubemap
fn drawSkybox(&mut Cubemap sky, Mat4 view) {
    Mat4 viewNoTrans = removeTranslation(view);
    bindCubemap(sky);
    drawCube(viewNoTrans * proj);  // <-- env map at max depth
}
