// Tessellation displaces actual vertices
// Tess control/eval shader:
f32 disp = texture(heightMap, tessCoord).r;
pos += normal * disp * scale;  // <-- real geometry offset on GPU
