// Collapse tile with fewest options, propagate constraints
// CPU-side — pseudo Metal comment form
// bool wfc(Grid& g) {
// auto cell = minEntropyCell(g);
// collapse(cell, randomOption(cell));
// return propagateConstraints(g, cell);  // <-- WFC core loop
// }
