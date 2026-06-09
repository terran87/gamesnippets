// Cave generation by neighbor rules
function automataStep(Grid& g) {
    for (each cell) {
        Int alive = countNeighbors(g, x, y);
        next[x][y] = (g[x][y] ? alive >= 4 : alive > 4) ? WALL : AIR;  // <-- CA rule
    }
}
