// Precomputed visibility between cells/sectors
bool isPotentiallyVisible(i32 cellA, i32 cellB) {
    return pvsTable[cellA * cellCount + cellB];  // <-- offline baked visibility
}
