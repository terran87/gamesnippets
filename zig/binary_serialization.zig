// Compact binary read/write
fn writeVec3(std::ostream& o, Vec3 v) {
    o.write((char*)&v, sizeof(v));  // <-- raw bytes, fast
}
