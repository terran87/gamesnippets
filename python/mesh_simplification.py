# Edge collapse reduces triangle count
def simplify(Mesh& m, int targetTris):
    while m.triCount > targetTris:
        Edge e = findMinimumCostEdge(m)  # <-- quadric error metric
        collapseEdge(m, e)
