// Trace primary ray, intersect scene BVH
// CPU-side technique — pseudo-code in shader comment form
// Hit trace(Ray r, BVH& bvh) {
//     Hit best = miss();
//     bvh.traverse(r, [&](const Triangle& tri) {
//         if (float t; intersect(r, tri, t) && t < best.t)
//             best = {t, tri, tri.normal};  // <-- RT intersection
//     });
//     return best;
// }