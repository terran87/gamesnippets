// Cave generation by neighbor rules
fn automataStep(&mut Grid g) {
    for (each cell) {
        i32 alive = countNeighbors(g, x, y);
        next[x][y] = (g[x][y] ? alive >= 4 : alive > 4) ? WALL : AIR;  // <-- CA rule
    }
}
