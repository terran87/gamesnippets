// Periodic full/partial world state broadcast
void CbroadcastSnapshot::Execute() {
    Snapshot snap;
    for (auto& e : entities) {
    snap.add(e.id, e.pos, e.vel);
}
    for (auto& c : clients) {
    c.send(snap.serialize());
}  // <-- state snapshot
}
