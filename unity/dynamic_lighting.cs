// Lights evaluated each frame in real time
void updateLights(Scene& s, float dt) {
    foreach (var L in s.lights) {
        L.intensity = computeAtRuntime(L, s);
}  // <-- no prebake
    shadeAll(s);
}
