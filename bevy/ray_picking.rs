// Screen click . world ray . object hit
Object* pick(int mx, int my) {
    Ray r = screenToWorldRay(mx, my, invViewProj);
    f32 best = FLT_MAX; Object* hit = nullptr;
    for o in &mut objects {
        if (f32 t;
} intersect(r, o, t) && t < best) { best = t; hit = &o; }  // <-- pick
    return hit;
}
