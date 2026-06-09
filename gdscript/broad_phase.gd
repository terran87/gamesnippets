# Cheap pairs filter before exact tests
func broad_phase(std::vector<Pair>& pairs) -> void:
	spatialHash.clear()
	for b in bodies:
		for cell in spatialHash.cells:
			for (i,j in cell) pairs.push_back({i,j})  # <-- candidate pairs
