// Combine shapes via min/max of SDFs
Float csgUnion(Float a, Float b) { return min(a, b); }
Float csgSubtract(Float a, Float b) { return max(a, -b); }  // <-- boolean ops
