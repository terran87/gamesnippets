// Hull shader subdivides patches on GPU
// Tess eval: interpolate control points by tessCoord
Vector3 pos = mix(mix(p0,p1,u), mix(p2,p3,u), v);  // <-- subdivided surface
