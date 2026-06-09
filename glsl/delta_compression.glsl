// Send only changed fields vs baseline
// CPU-side technique — pseudo-code in shader comment form
// void sendDelta(Player& p, Player& baseline) {
//     BitWriter w;
//     if (p.pos != baseline.pos) { w.writeFlag(1); w.writeVec3(p.pos); }  // <-- bit flags
//     else w.writeFlag(0);
// }