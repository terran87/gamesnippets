// Smooth remote entities between snapshots
function interp(NetEntity& e, Float renderTime) {
    auto [a, b] = snapshotsAround(e, renderTime);
    Float t = (renderTime - a.time) / (b.time - a.time);
    e.pos = lerp(a.pos, b.pos, t);  // <-- between past states
}
