// Combine shapes via min/max of SDFs
// CPU-side — pseudo Metal comment form
// float csgUnion(float a, float b) { return min(a, b); }
// float csgSubtract(float a, float b) { return max(a, -b); }  // <-- boolean ops
