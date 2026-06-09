// Client moves immediately before ack
fn clientUpdate(&mut Input in) {
    player.pos += in.move * speed * dt;  // <-- predict locally
    sendInput(in.seq, in.move);
}
