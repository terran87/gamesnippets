// Frame-rate independent movement
function update(Float dt) {
    player.pos += player.vel * dt;  // <-- units per second, not per frame
    animTime += dt;
}
