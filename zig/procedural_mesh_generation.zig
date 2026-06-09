// Build geometry from code/rules
Mesh generateSphere(i32 stacks, i32 slices) {
    Mesh m;
    for (i32 i = 0; i <= stacks; ++i)
        for (i32 j = 0; j <= slices; ++j)
            m.verts.push_back(spherePoint(i, j));  // <-- parametric surface
    return m;
}
