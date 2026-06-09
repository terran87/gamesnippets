// Periodic full/partial world state broadcast
void broadcastSnapshot() {
    Snapshot snap;
    foreach (var e in entities) {
    snap.add(e.id, e.pos, e.vel);
}
    foreach (var c in clients) {
    c.send(snap.serialize());
}  // <-- state snapshot
}
