// Iso-surface from scalar field on grid
fn marchingCubes(&mut Grid g, f32 iso) {
    for (each cell) {
        i32 caseIdx = 0;
        for (i32 i = 0; i < 8; ++i)
            if (g.corner(i) < iso) caseIdx |= (1 << i);  // <-- lookup table triangulation
        emitTriangles(edgeTable[caseIdx], g);
    }
}
