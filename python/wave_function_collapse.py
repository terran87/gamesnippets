# Collapse tile with fewest options, propagate constraints
def wfc(Grid& g):  # -> bool
    auto cell = minEntropyCell(g)
    collapse(cell, randomOption(cell))
    def propagate_constraints(g, cell):  # -> return  # <-- WFC core loop
