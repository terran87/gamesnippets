// Periodic full/partial world state broadcast
fn broadcastSnapshot() {
    Snapshot snap;
    for e in &mut entities {
    snap.add(e.id, e.pos, e.vel);
}
    for c in &mut clients {
    c.send(snap.serialize());
}  // <-- state snapshot
}
