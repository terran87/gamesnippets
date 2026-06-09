cbuffer Constants : register(b0) { float4 params; };

// Hull shader subdivides patches on GPU
// Tess eval: interpolate control points by tessCoord
float3 pos = lerp(lerp(p0,p1,u), lerp(p2,p3,u), v);  // <-- subdivided surface
