// Guess motion when packet is late
fn extrapolate(&mut NetEntity e, f32 dt) {
    e.pos += e.vel * dt;  // <-- dead reckoning
}
