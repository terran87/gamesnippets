// Periodic full/partial world state broadcast
broadcastSnapshot :: proc() {
    Snapshot snap;
    for &e in entities {
    snap.add(e.id, e.pos, e.vel);
}
    for &c in clients {
    c.send(snap.serialize());
}  // <-- state snapshot
}
