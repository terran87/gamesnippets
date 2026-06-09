// Iso-surface from scalar field on grid
function marchingCubes(Grid& g, Float iso) {
    for (each cell) {
        Int caseIdx = 0;
        for (Int i = 0; i < 8; ++i)
            if (g.corner(i) < iso) caseIdx |= (1 << i);  // <-- lookup table triangulation
        emitTriangles(edgeTable[caseIdx], g);
    }
}
