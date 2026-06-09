// Send only changed fields vs baseline
void sendDelta(ref Player p, ref Player baseline) {
    BitWriter w;
    if (p.pos != baseline.pos) { w.writeFlag(1); w.writeVec3(p.pos); }  // <-- bit flags
    else w.writeFlag(0);
}
