# Cheap pairs filter before exact tests
def broad_phase(std::vector<Pair>& pairs):
    spatialHash.clear()
    for b in bodies:
        for cell in spatialHash.cells:
            for (i,j in cell) pairs.push_back(  # <-- candidate pairs
                i,j})
