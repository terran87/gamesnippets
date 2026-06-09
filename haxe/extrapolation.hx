// Guess motion when packet is late
function extrapolate(NetEntity& e, Float dt) {
    e.pos += e.vel * dt;  // <-- dead reckoning
}
