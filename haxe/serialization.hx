// Save/load struct to binary stream
function serialize(Writer& w, const Player& p) {
    w.write(p.health);
    w.write(p.pos);
    w.writeString(p.name);  // <-- field order matters
}
