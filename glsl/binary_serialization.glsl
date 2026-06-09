#version 330 core

// Compact binary read/write
void writeVec3(std::ostream& o, vec3 v) {
    o.write((char*)&v, sizeof(v));  // <-- raw bytes, fast
}
