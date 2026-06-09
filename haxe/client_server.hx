// Server authoritative simulation
function serverTick() {
    for (c in clients) {
    applyInput(c.input);
}
    simulate(world);
    broadcastSnapshot(world);  // <-- server is source of truth
}
