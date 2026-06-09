// Tessellation displaces actual vertices
// Tess control/eval shader:
Float disp = texture(heightMap, tessCoord).r;
pos += normal * disp * scale;  // <-- real geometry offset on GPU
