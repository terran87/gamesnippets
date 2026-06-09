// Guess motion when packet is late
extrapolate :: proc(NetEntity& e, f32 dt) {
    e.pos += e.vel * dt;  // <-- dead reckoning
}
