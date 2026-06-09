// GPU buffer holding per-vertex attributes
// CPU-side technique — pseudo-code in shader comment form
// struct Vertex { float pos[3], uv[2], normal[3]; };
// GLuint vbo;
// glGenBuffers(1, &vbo);
// glBindBuffer(GL_ARRAY_BUFFER, vbo);
// glBufferData(GL_ARRAY_BUFFER, count * sizeof(Vertex), data, GL_STATIC_DRAW);  // <-- upload