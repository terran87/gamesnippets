#version 330 core

// Tessellation displaces actual vertices
// Tess control/eval shader:
float disp = texture(heightMap, tessCoord).r;
pos += normal * disp * scale;  // <-- real geometry offset on GPU
