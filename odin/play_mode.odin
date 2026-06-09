// Toggle simulation inside editor
togglePlay :: proc() {
    if (!playing) { snapshot = serializeScene(); playing = true; }
    else { deserializeScene(snapshot); playing = false; }  // <-- revert on stop
}
