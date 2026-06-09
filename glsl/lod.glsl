// Pick mesh detail by distance to camera
// CPU-side technique — pseudo-code in shader comment form
// Mesh* selectLOD(Object& o, float dist) {
//     if (dist < 20) return o.lod0;
//     if (dist < 80) return o.lod1;
//     return o.lod2;  // <-- fewer triangles far away
// }