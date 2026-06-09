# Edge collapse reduces triangle count
func simplify(Mesh& m, int targetTris) -> void:
	while (m.triCount > targetTris)
	Edge e = findMinimumCostEdge(m)  # <-- quadric error metric
	collapseEdge(m, e)
