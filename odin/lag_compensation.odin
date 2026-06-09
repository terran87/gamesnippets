// Server rewinds to shooter's view time
hitscan :: proc(Player& shooter, vec3 dir) {
    f32 t = now - shooter.latency;
    world.rewind(t);  // <-- historical hit test
    bool hit = raycast(shooter.eye, dir);
    world.restore();
}
