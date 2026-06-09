# Toggle simulation inside editor
def toggle_play():
    if !playing:
            snapshot = serializeScene(); playing = true
        else  # <-- revert on stop
            deserializeScene(snapshot); playing = false
