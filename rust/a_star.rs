// Classic &mut A on grid/graph
Vec<Node*> aStar(&mut Node start, &mut Node goal) {
    openSet.push(start);
    while (!openSet.empty()) {
        &mut Node n = popLowestF();
        if (n == goal) return reconstruct(n);
        for nb in &n.neighbors {
            f32 g = n.g + cost(n, nb);
            if (g < nb.g) { nb.g = g; nb.f = g + heuristic(nb, goal); nb.parent = n; }  // <-- A*
        }
    }
    return {};
}
