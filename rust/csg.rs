// Combine shapes via min/max of SDFs
f32 csgUnion(f32 a, f32 b) { return min(a, b); }
f32 csgSubtract(f32 a, f32 b) { return max(a, -b); }  // <-- boolean ops
