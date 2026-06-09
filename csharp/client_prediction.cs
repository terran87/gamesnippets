// Client moves immediately before ack
void clientUpdate(ref Input in) {
    player.pos += in.move * speed * dt;  // <-- predict locally
    sendInput(in.seq, in.move);
}
