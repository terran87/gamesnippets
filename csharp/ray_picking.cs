// Screen click . world ray . object hit
Object pick(int mx, int my) {
    Ray r = screenToWorldRay(mx, my, invViewProj);
    float best = float.MaxValue; Object hit = null;
    foreach (var o in objects) {
        if (float t;
} intersect(r, o, t) && t < best) { best = t; hit = &o; }  // <-- pick
    return hit;
}
