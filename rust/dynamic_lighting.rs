// Lights evaluated each frame in real time
fn updateLights(&mut Scene s, f32 dt) {
    for L in &mut s.lights {
        L.intensity = computeAtRuntime(L, s);
}  // <-- no prebake
    shadeAll(s);
}
