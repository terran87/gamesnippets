# GPU discards triangles facing away
def setup_backface_culling():
    enableCullFace(GL_BACK)  # <-- winding order determines front face
    glFrontFace(GL_CCW)
