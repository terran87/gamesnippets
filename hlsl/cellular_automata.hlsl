// Cave generation by neighbor rules
// CPU-side — pseudo HLSL comment form
// void automataStep(Grid& g) {
//     for (each cell) {
//         int alive = countNeighbors(g, x, y);
//         next[x][y] = (g[x][y] ? alive >= 4 : alive > 4) ? WALL : AIR;  // <-- CA rule
//     }
// }
