// Collapse tile with fewest options, propagate constraints
bool wfc(&mut Grid g) {
    auto cell = minEntropyCell(g);
    collapse(cell, randomOption(cell));
    return propagateConstraints(g, cell);  // <-- WFC core loop
}
