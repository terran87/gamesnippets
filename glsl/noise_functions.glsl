// Generic noise utility for procedural content
// CPU-side technique — pseudo-code in shader comment form
// float hash(int x, int y) { return fract(sin(x*127.1f + y*311.7f) * 43758.5453f); }
// float valueNoise(float x, float y) { /* lerp corner hashes */ return n; }  // <-- building block