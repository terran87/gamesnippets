// Toggle simulation inside editor
// CPU-side technique — pseudo-code in shader comment form
// void togglePlay() {
//     if (!playing) { snapshot = serializeScene(); playing = true; }
//     else { deserializeScene(snapshot); playing = false; }  // <-- revert on stop
// }