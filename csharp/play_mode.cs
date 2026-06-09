// Toggle simulation inside editor
void togglePlay() {
    if (!playing) { snapshot = serializeScene(); playing = true; }
    else { deserializeScene(snapshot); playing = false; }  // <-- revert on stop
}
