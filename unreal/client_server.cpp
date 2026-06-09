// Server authoritative simulation
void UserverTick::Run() {
    for (auto& c : clients) {
    applyInput(c.input);
}
    simulate(world);
    broadcastSnapshot(world);  // <-- server is source of truth
}
