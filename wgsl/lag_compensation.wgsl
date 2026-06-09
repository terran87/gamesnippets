@group(0) @binding(0) var t_diffuse: texture_2d<f32>;
@group(0) @binding(1) var s_diffuse: sampler;

// Server rewinds to shooter's view time
void hitscan(Player& shooter, vec3<f32> dir) {
    f32 t = now - shooter.latency;
    world.rewind(t);  // <-- historical hit test
    bool hit = raycast(shooter.eye, dir);
    world.restore();
}
