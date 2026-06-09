// Server rewinds to shooter's view time
function hitscan(Player& shooter, vec3 dir) {
    Float t = now - shooter.latency;
    world.rewind(t);  // <-- historical hit test
    Bool hit = raycast(shooter.eye, dir);
    world.restore();
}
