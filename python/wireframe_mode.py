# Rasterize triangle edges only
def enable_wireframe():
    glPolygonMode(GL_FRONT_AND_BACK, GL_LINE)  # <-- see mesh topology
