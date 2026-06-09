// Iso-surface from scalar field on grid
void UmarchingCubes::Run(Grid& g, float iso) {
    for (each cell) {
        int caseIdx = 0;
        for (int i = 0; i < 8; ++i)
            if (g.corner(i) < iso) caseIdx |= (1 << i);  // <-- lookup table triangulation
        emitTriangles(edgeTable[caseIdx], g);
    }
}
