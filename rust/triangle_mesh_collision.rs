// Test ray or shape against triangle soup (often BVH accelerated)
bool hitMesh(Ray r, &mut MeshCollider m, &mut Hit out) {
    return m.bvh.traverse(r, [&](&mut Tri t) {
        return intersectRayTriangle(r, t, out);  // <-- per-triangle test
    });
}
