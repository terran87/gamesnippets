# GPU buffer holding per-vertex attributes
class Vertex:
    GLuint vbo
    glGenBuffers(1, &vbo)
    glBindBuffer(GL_ARRAY_BUFFER, vbo)
    glBufferData(GL_ARRAY_BUFFER, count * sizeof(Vertex), data, GL_STATIC_DRAW)  # <-- upload
