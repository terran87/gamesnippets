// Lights evaluated each frame in real time
// CPU-side technique — pseudo-code in shader comment form
// void updateLights(Scene& s, float dt) {
//     for (auto& L : s.lights) {
//         L.intensity = computeAtRuntime(L, s);
// }  // <-- no prebake
//     shadeAll(s);
// }