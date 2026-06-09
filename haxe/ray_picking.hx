// Screen click . world ray . object hit
Object* pick(Int mx, Int my) {
    Ray r = screenToWorldRay(mx, my, invViewProj);
    Float best = FLT_MAX; Object* hit = nullptr;
    for (o in objects) {
        if (Float t;
} intersect(r, o, t) && t < best) { best = t; hit = &o; }  // <-- pick
    return hit;
}
