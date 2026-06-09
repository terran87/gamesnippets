// Cast ray, find nearest hit
// CPU-side technique — pseudo-code in shader comment form
// bool raycast(Vec3 origin, Vec3 dir, float maxT, Hit& hit) {
//     for (auto& obj : objects) {
//         float t;
//         if (intersect(origin, dir, obj.bounds, t) && t < hit.t)
//             hit = {obj, t};  // <-- first hit along ray
//     }
//     return hit.valid;
// }