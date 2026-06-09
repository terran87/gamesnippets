// Compact binary read/write
fn writeVec3(Writer o, Vec3 v) {
    o.write((char*)&v, sizeof(v));  // <-- raw bytes, fast
}
