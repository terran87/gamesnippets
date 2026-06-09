// Immediate lines/boxes for visualization
// CPU-side technique — pseudo-code in shader comment form
// void debugDrawAABB(AABB b, Color c) {
//     drawLine(b.min, {b.max.x,b.min.y,b.min.z}, c);
    // ... 12 edges  <-- overlay geometry
// }