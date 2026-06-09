// Compact binary read/write
void writeVec3(std::ref ostream o, Vector3 v) {
    o.write((char*)&v, sizeof(v));  // <-- raw bytes, fast
}
