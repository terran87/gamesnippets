// Periodic full/partial world state broadcast
fn broadcastSnapshot() {
    Snapshot snap;
    for (entities) |*const| e {
    snap.add(e.id, e.pos, e.vel);
}
    for (clients) |*const| c {
    c.send(snap.serialize());
}  // <-- state snapshot
}
