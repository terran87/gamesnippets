// Frame-rate independent movement
void Uupdate::Run(float dt) {
    player.pos += player.vel * dt;  // <-- units per second, not per frame
    animTime += dt;
}
