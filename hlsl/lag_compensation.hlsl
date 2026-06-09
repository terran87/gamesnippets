cbuffer Constants : register(b0) { float4 params; };

// Server rewinds to shooter's view time
void hitscan(Player& shooter, float3 dir) {
    float t = now - shooter.latency;
    world.rewind(t);  // <-- historical hit test
    bool hit = raycast(shooter.eye, dir);
    world.restore();
}
