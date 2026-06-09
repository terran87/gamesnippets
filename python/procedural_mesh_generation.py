# Build geometry from code/rules
def generate_sphere(int stacks, int slices):  # -> Mesh
    Mesh m
    for (int i = 0; i <= stacks; ++i)
    for (int j = 0; j <= slices; ++j)
    m.verts.push_back(spherePoint(i, j))  # <-- parametric surface
    return m
