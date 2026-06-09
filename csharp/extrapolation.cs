// Guess motion when packet is late
void extrapolate(ref NetEntity e, float dt) {
    e.pos += e.vel * dt;  // <-- dead reckoning
}
