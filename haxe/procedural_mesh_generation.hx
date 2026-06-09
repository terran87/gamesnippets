// Build geometry from code/rules
Mesh generateSphere(Int stacks, Int slices) {
    Mesh m;
    for (Int i = 0; i <= stacks; ++i)
        for (Int j = 0; j <= slices; ++j)
            m.verts.push_back(spherePoint(i, j));  // <-- parametric surface
    return m;
}
