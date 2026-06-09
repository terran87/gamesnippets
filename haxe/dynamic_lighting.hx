// Lights evaluated each frame in real time
function updateLights(Scene& s, Float dt) {
    for (L in s.lights) {
        L.intensity = computeAtRuntime(L, s);
}  // <-- no prebake
    shadeAll(s);
}
