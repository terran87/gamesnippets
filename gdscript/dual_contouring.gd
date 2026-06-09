# Sharp features via dual grid / QEF minimization
func dual_contour(Cell& c) -> void:
	vec3 pos = solveQEF(c.intersections)  # <-- vertex from plane intersections
	vec3 normal = averageGradient(c)
	emitVertex(pos, normal)
