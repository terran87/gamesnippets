cbuffer Constants : register(b0) { float4 params; };

// Draw cube/sphere at infinity with cubemap
void drawSkybox(Cubemap& sky, mat4 view) {
    mat4 viewNoTrans = removeTranslation(view);
    bindCubemap(sky);
    drawCube(viewNoTrans * proj);  // <-- env map at max depth
}
