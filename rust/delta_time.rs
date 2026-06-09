// Frame-rate independent movement
fn update(f32 dt) {
    player.pos += player.vel * dt;  // <-- units per second, not per frame
    animTime += dt;
}
