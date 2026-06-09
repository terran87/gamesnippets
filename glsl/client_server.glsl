// Server authoritative simulation
// CPU-side technique — pseudo-code in shader comment form
// void serverTick() {
//     for (auto& c : clients) {
//     applyInput(c.input);
// }
//     simulate(world);
//     broadcastSnapshot(world);  // <-- server is source of truth
// }