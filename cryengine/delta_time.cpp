// Frame-rate independent movement
void Cupdate::Execute(float dt) {
    player.pos += player.vel * dt;  // <-- units per second, not per frame
    animTime += dt;
}
