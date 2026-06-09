// Save/load struct to binary stream
fn serialize(&mut Writer w, const &mut Player p) {
    w.write(p.health);
    w.write(p.pos);
    w.writeString(p.name);  // <-- field order matters
}
