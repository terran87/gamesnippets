// Accumulate mouse delta into view angles
function mouseLook(Player& p, Float dx, Float dy) {
    p.yaw   += dx * sensitivity;
    p.pitch  = clamp(p.pitch - dy * sensitivity, -89.f, 89.f);  // <-- look
}
