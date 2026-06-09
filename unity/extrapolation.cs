// Guess motion when packet is late
void extrapolate(NetEntity& e, float dt) {
    e.pos += e.vel * dt;  // <-- dead reckoning
}
