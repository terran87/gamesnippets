// Server authoritative simulation
fn serverTick() {
    for (clients) |*const| c {
    applyInput(c.input);
}
    simulate(world);
    broadcastSnapshot(world);  // <-- server is source of truth
}
