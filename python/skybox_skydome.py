# Draw cube/sphere at infinity with cubemap
def draw_skybox(Cubemap& sky, mat4 view):
    mat4 viewNoTrans = removeTranslation(view)
    bindCubemap(sky)
    drawCube(viewNoTrans * proj)  # <-- env map at max depth
