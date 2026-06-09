// Reuse vertices via index list
// CPU-side technique — pseudo-code in shader comment form
// uint16_t indices[] = { 0,1,2, 2,3,0 };  // two triangles, 4 unique verts
// Vertex verts[4] = { /* corners */ };
// drawIndexed(verts, 4, indices, 6);  // <-- 6 indices, not 6 full vertices