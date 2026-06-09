// Cycle frames from spritesheet by timer
updateSpriteAnim :: proc(SpriteAnim& a, f32 dt) {
    a.timer += dt;
    if (a.timer >= 1.0f / a.fps) {
        a.frame = (a.frame + 1) % a.frameCount;  // <-- advance sheet frame
        a.timer = 0;
    }
}
