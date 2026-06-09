// Accumulate mouse delta into view angles
void CmouseLook::Execute(Player& p, float dx, float dy) {
    p.yaw   += dx * sensitivity;
    p.pitch  = clamp(p.pitch - dy * sensitivity, -89.f, 89.f);  // <-- look
}
