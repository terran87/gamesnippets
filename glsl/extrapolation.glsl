// Guess motion when packet is late
// CPU-side technique — pseudo-code in shader comment form
// void extrapolate(NetEntity& e, float dt) {
//     e.pos += e.vel * dt;  // <-- dead reckoning
// }