// Lights evaluated each frame in real time
void CupdateLights::Execute(Scene& s, float dt) {
    for (auto& L : s.lights) {
        L.intensity = computeAtRuntime(L, s);
}  // <-- no prebake
    shadeAll(s);
}
