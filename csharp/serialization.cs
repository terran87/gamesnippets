// Save/load struct to binary stream
void serialize(ref Writer w, const ref Player p) {
    w.write(p.health);
    w.write(p.pos);
    w.writeString(p.name);  // <-- field order matters
}
