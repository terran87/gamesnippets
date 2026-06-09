// Accumulate mouse delta into view angles
// CPU-side — pseudo Metal comment form
// void mouseLook(Player& p, float dx, float dy) {
// p.yaw   += dx * sensitivity;
// p.pitch  = clamp(p.pitch - dy * sensitivity, -89.f, 89.f);  // <-- look
// }
