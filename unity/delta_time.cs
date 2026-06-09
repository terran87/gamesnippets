// Frame-rate independent movement
void update(float dt) {
    player.pos += player.vel * dt;  // <-- units per second, not per frame
    animTime += dt;
}
