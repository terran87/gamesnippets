# Classic A* on grid/graph
def a_star(Node* start, Node* goal):  # -> std::vector<Node*>
    openSet.push(start)
    while not openSet.empty():
        Node* n = popLowestF()
        if n == goal:
            return reconstruct(n)
        for nb in n->neighbors:
            float g = n->g + cost(n, nb)
            if g < nb->g:  # <-- A*
                    nb->g = g; nb->f = g + heuristic(nb, goal); nb->parent = n
        return
