cbuffer Constants : register(b0) { float4 params; };

// Tessellation displaces actual vertices
// Tess control/eval shader:
float disp = texture(heightMap, tessCoord).r;
pos += normal * disp * scale;  // <-- real geometry offset on GPU
