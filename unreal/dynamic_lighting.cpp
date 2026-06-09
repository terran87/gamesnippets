// Lights evaluated each frame in real time
void UupdateLights::Run(Scene& s, float dt) {
    for (auto& L : s.lights) {
        L.intensity = computeAtRuntime(L, s);
}  // <-- no prebake
    shadeAll(s);
}
