// Client moves immediately before ack
function clientUpdate(Input& in) {
    player.pos += in.move * speed * dt;  // <-- predict locally
    sendInput(in.seq, in.move);
}
