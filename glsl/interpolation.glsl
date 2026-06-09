// Smooth remote entities between snapshots
// CPU-side technique — pseudo-code in shader comment form
// void interp(NetEntity& e, float renderTime) {
//     auto [a, b] = snapshotsAround(e, renderTime);
//     float t = (renderTime - a.time) / (b.time - a.time);
//     e.pos = lerp(a.pos, b.pos, t);  // <-- between past states
// }