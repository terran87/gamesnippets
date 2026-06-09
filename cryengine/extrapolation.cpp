// Guess motion when packet is late
void Cextrapolate::Execute(NetEntity& e, float dt) {
    e.pos += e.vel * dt;  // <-- dead reckoning
}
