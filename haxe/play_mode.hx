// Toggle simulation inside editor
function togglePlay() {
    if (!playing) { snapshot = serializeScene(); playing = true; }
    else { deserializeScene(snapshot); playing = false; }  // <-- revert on stop
}
