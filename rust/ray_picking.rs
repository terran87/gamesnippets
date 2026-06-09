// Screen click . world ray . object hit
&mut Object pick(i32 mx, i32 my) {
    Ray r = screenToWorldRay(mx, my, invViewProj);
    f32 best = f32::MAX; &mut Object hit = null;
    for o in &mut objects {
        if (f32 t;
} intersect(r, o, t) && t < best) { best = t; hit = &o; }  // <-- pick
    return hit;
}
