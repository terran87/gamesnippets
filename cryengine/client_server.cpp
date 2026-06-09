// Server authoritative simulation
void CserverTick::Execute() {
    for (auto& c : clients) {
    applyInput(c.input);
}
    simulate(world);
    broadcastSnapshot(world);  // <-- server is source of truth
}
