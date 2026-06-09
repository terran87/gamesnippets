// Client moves immediately before ack
// CPU-side technique — pseudo-code in shader comment form
// void clientUpdate(Input& in) {
//     player.pos += in.move * speed * dt;  // <-- predict locally
//     sendInput(in.seq, in.move);
// }