# Precomputed visibility between cells/sectors
def is_potentially_visible(int cellA, int cellB):  # -> bool
    return pvsTable[cellA * cellCount + cellB]  # <-- offline baked visibility
