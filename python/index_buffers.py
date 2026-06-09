# Reuse vertices via index list
uint16_t indices[] =  # two triangles, 4 unique verts
    0,1,2, 2,3,0
Vertex verts[4] =
    /* corners */
drawIndexed(verts, 4, indices, 6)  # <-- 6 indices, not 6 full vertices
