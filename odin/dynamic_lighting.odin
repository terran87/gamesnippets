// Lights evaluated each frame in real time
updateLights :: proc(Scene& s, f32 dt) {
    for &L in s.lights {
        L.intensity = computeAtRuntime(L, s);
}  // <-- no prebake
    shadeAll(s);
}
