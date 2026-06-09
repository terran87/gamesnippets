// Precomputed visibility between cells/sectors
Bool isPotentiallyVisible(Int cellA, Int cellB) {
    return pvsTable[cellA * cellCount + cellB];  // <-- offline baked visibility
}
