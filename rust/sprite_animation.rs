// Cycle frames from spritesheet by timer
fn updateSpriteAnim(&mut SpriteAnim a, f32 dt) {
    a.timer += dt;
    if (a.timer >= 1.0f / a.fps) {
        a.frame = (a.frame + 1) % a.frameCount;  // <-- advance sheet frame
        a.timer = 0;
    }
}
