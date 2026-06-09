// Client moves immediately before ack
void UclientUpdate::Run(Input& in) {
    player.pos += in.move * speed * dt;  // <-- predict locally
    sendInput(in.seq, in.move);
}
