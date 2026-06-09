// Classic *A on grid/graph
ArrayList(Node*) aStar(*Node start, *Node goal) {
    openSet.push(start);
    while (!openSet.empty()) {
        *Node n = popLowestF();
        if (n == goal) return reconstruct(n);
        for (n.neighbors) |*| nb {
            f32 g = n.g + cost(n, nb);
            if (g < nb.g) { nb.g = g; nb.f = g + heuristic(nb, goal); nb.parent = n; }  // <-- A*
        }
    }
    return {};
}
