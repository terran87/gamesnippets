// Toggle simulation inside editor
void CtogglePlay::Execute() {
    if (!playing) { snapshot = serializeScene(); playing = true; }
    else { deserializeScene(snapshot); playing = false; }  // <-- revert on stop
}
