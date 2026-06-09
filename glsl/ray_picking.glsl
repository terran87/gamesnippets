// Screen click -> world ray -> object hit
// CPU-side technique — pseudo-code in shader comment form
// Object* pick(int mx, int my) {
//     Ray r = screenToWorldRay(mx, my, invViewProj);
//     float best = FLT_MAX; Object* hit = nullptr;
//     for (auto& o : objects) {
//         if (float t;
// } intersect(r, o, t) && t < best) { best = t; hit = &o; }  // <-- pick
//     return hit;
// }