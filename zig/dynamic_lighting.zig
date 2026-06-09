// Lights evaluated each frame in real time
fn updateLights(Scene& s, f32 dt) {
    for (s.lights) |*const| L {
        L.intensity = computeAtRuntime(L, s);
}  // <-- no prebake
    shadeAll(s);
}
