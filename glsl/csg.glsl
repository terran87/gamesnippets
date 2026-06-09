// Combine shapes via min/max of SDFs
// CPU-side technique — pseudo-code in shader comment form
// float csgUnion(float a, float b) { return min(a, b); }
// float csgSubtract(float a, float b) { return max(a, -b); }  // <-- boolean ops