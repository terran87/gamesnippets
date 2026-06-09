// Save/load struct to binary stream
void serialize(Writer& w, const Player& p) {
    w.write(p.health);
    w.write(p.pos);
    w.writeString(p.name);  // <-- field order matters
}
