// Test ray or shape against triangle soup (often BVH accelerated)
bool hitMesh(Ray r, ref MeshCollider m, ref Hit out) {
    return m.bvh.traverse(r, [&](ref Tri t) {
        return intersectRayTriangle(r, t, out);  // <-- per-triangle test
    });
}
