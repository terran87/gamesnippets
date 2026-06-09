cbuffer Constants : register(b0) { float4 params; };

// Rotate around focal point
void orbitCamera(Camera& c, float3 target, float yaw, float pitch, float dist) {
    c.pos.x = target.x + cos(pitch) * sin(yaw) * dist;
    c.pos.y = target.y + sin(pitch) * dist;
    c.pos.z = target.z + cos(pitch) * cos(yaw) * dist;  // <-- spherical coords
    c.view = lookAt(c.pos, target, up);
}
