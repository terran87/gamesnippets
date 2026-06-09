// Screen click . world ray . object hit
*Object pick(i32 mx, i32 my) {
    Ray r = screenToWorldRay(mx, my, invViewProj);
    f32 best = std.math.floatMax(f32); *Object hit = null;
    for (objects) |*const| o {
        if (f32 t;
} intersect(r, o, t) && t < best) { best = t; hit = &o; }  // <-- pick
    return hit;
}
