// Precomputed visibility between cells/sectors
// CPU-side technique — pseudo-code in shader comment form
// bool isPotentiallyVisible(int cellA, int cellB) {
//     return pvsTable[cellA * cellCount + cellB];  // <-- offline baked visibility
// }