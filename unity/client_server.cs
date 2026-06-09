// Server authoritative simulation
void serverTick() {
    foreach (var c in clients) {
    applyInput(c.input);
}
    simulate(world);
    broadcastSnapshot(world);  // <-- server is source of truth
}
