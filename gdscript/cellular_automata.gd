# Cave generation by neighbor rules
func automata_step(Grid& g) -> void:
	for (each cell)
	int alive = countNeighbors(g, x, y)
	next[x][y] = (g[x][y] ? alive >= 4 : alive > 4) ? WALL : AIR  # <-- CA rule
