// Server rewinds to shooter's view time
fn hitscan(&mut Player shooter, Vec3 dir) {
    f32 t = now - shooter.latency;
    world.rewind(t);  // <-- historical hit test
    bool hit = raycast(shooter.eye, dir);
    world.restore();
}
