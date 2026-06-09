# Compact binary read/write
func write_vec3(std::ostream& o, vec3 v) -> void:
	o.write((char*)&v, sizeof(v))  # <-- raw bytes, fast
