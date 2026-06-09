# Rewind and replay after server correction
def on_server_state(State authoritative):
    if authoritative.pos != predicted.pos:
        player = authoritative
        for inp in unackedInputs:  # <-- replay
