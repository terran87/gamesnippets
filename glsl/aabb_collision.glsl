// Axis-aligned box overlap
// CPU-side technique — pseudo-code in shader comment form
// struct AABB { float min[3], max[3]; };
// bool collide(AABB a, AABB b) {
//     return a.min[0] <= b.max[0] && a.max[0] >= b.min[0] &&  // <-- per axis
//            a.min[1] <= b.max[1] && a.max[1] >= b.min[1] &&
//            a.min[2] <= b.max[2] && a.max[2] >= b.min[2];
// }