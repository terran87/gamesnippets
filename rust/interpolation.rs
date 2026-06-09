// Smooth remote entities between snapshots
fn interp(&mut NetEntity e, f32 renderTime) {
    auto [a, b] = snapshotsAround(e, renderTime);
    f32 t = (renderTime - a.time) / (b.time - a.time);
    e.pos = lerp(a.pos, b.pos, t);  // <-- between past states
}
