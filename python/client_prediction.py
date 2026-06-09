# Client moves immediately before ack
def client_update(Input& in):
    player.pos += in.move * speed * dt  # <-- predict locally
    sendInput(in.seq, in.move)
