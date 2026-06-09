// Test ray or shape against triangle soup (often BVH accelerated)
// CPU-side technique — pseudo-code in shader comment form
// bool hitMesh(Ray r, MeshCollider& m, Hit& out) {
//     return m.bvh.traverse(r, [&](Tri& t) {
//         return intersectRayTriangle(r, t, out);  // <-- per-triangle test
//     });
// }