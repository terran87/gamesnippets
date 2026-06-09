// Server authoritative simulation
void serverTick() {
    for (auto& c : clients) {
    applyInput(c.input);
}
    simulate(world);
    broadcastSnapshot(world);  // <-- server is source of truth
}