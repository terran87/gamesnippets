// Accumulate mouse delta into view angles
mouseLook :: proc(Player& p, f32 dx, f32 dy) {
    p.yaw   += dx * sensitivity;
    p.pitch  = clamp(p.pitch - dy * sensitivity, -89.f, 89.f);  // <-- look
}
