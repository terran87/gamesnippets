// Precomputed visibility between cells/sectors
bool isPotentiallyVisible(int cellA, int cellB) {
    return pvsTable[cellA * cellCount + cellB];  // <-- offline baked visibility
}
