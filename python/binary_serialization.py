# Compact binary read/write
def write_vec3(std::ostream& o, vec3 v):
    o.write((char*)&v, sizeof(v))  # <-- raw bytes, fast
