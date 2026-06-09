// Toggle simulation inside editor
void UtogglePlay::Run() {
    if (!playing) { snapshot = serializeScene(); playing = true; }
    else { deserializeScene(snapshot); playing = false; }  // <-- revert on stop
}
