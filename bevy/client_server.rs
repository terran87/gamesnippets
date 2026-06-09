// Server authoritative simulation
fn serverTick() {
    for c in &mut clients {
    applyInput(c.input);
}
    simulate(world);
    broadcastSnapshot(world);  // <-- server is source of truth
}
